const functions = require("firebase-functions");
const admin = require("firebase-admin");

admin.initializeApp();

const db = admin.firestore();
const messaging = admin.messaging();

/**
 * Daily Birthday Reminder Function
 * Runs daily to check for upcoming birthdays and send notifications
 * Triggered by Cloud Scheduler
 */
exports.dailyBirthdayReminder = functions.pubsub
  .schedule("0 8 * * *") // Runs daily at 8:00 AM UTC
  .timeZone("UTC")
  .onRun(async (context) => {
    console.log("Starting daily birthday reminder check");

    try {
      // Get all users
      const usersSnapshot = await db.collection("users").get();

      if (usersSnapshot.empty) {
        console.log("No users found");
        return;
      }

      // Process each user
      const promises = usersSnapshot.docs.map((userDoc) => {
        return processBirthdaysForUser(userDoc.id);
      });

      await Promise.all(promises);
      console.log("Daily birthday reminder check completed");
    } catch (error) {
      console.error("Error in daily birthday reminder:", error);
      throw new Error(`Failed to process birthday reminders: ${error.message}`);
    }
  });

/**
 * Process birthdays for a specific user
 */
async function processBirthdaysForUser(userId) {
  try {
    const userDoc = await db.collection("users").doc(userId).get();

    if (!userDoc.exists) {
      console.log(`User ${userId} not found`);
      return;
    }

    // Get user settings
    const settingsDoc = await db
      .collection("users")
      .doc(userId)
      .collection("settings")
      .doc("preferences")
      .get();

    const settings = settingsDoc.exists ? settingsDoc.data() : {};
    const notificationsEnabled = settings.notificationsEnabled !== false;

    if (!notificationsEnabled) {
      console.log(`Notifications disabled for user ${userId}`);
      return;
    }

    // Get all birthdays for the user
    const birthdaysSnapshot = await db
      .collection("users")
      .doc(userId)
      .collection("birthdays")
      .where("isArchived", "==", false)
      .get();

    if (birthdaysSnapshot.empty) {
      console.log(`No birthdays found for user ${userId}`);
      return;
    }

    const today = new Date();
    today.setUTCHours(0, 0, 0, 0);

    // Check each birthday
    for (const birthdayDoc of birthdaysSnapshot.docs) {
      const birthday = birthdayDoc.data();
      const dob = birthday.dateOfBirth.toDate();

      // Calculate next birthday
      let nextBirthday = new Date(
        today.getFullYear(),
        dob.getMonth(),
        dob.getDate()
      );

      if (nextBirthday < today) {
        nextBirthday = new Date(
          today.getFullYear() + 1,
          dob.getMonth(),
          dob.getDate()
        );
      }

      // Calculate days until birthday
      const daysUntil = Math.floor(
        (nextBirthday - today) / (1000 * 60 * 60 * 24)
      );

      // Check if reminder should be sent
      const reminderDays = birthday.reminderDaysBefore || 1;

      if (daysUntil === reminderDays || daysUntil === 0) {
        await sendBirthdayReminder(
          userId,
          birthday.name,
          daysUntil,
          birthdayDoc.id
        );
      }
    }
  } catch (error) {
    console.error(`Error processing birthdays for user ${userId}:`, error);
  }
}

/**
 * Send birthday reminder notification
 */
async function sendBirthdayReminder(
  userId,
  birthdayName,
  daysUntil,
  birthdayId
) {
  try {
    let message = "";

    if (daysUntil === 0) {
      message = `🎉 ${birthdayName}'s birthday is today! Don't forget to send wishes!`;
    } else if (daysUntil === 1) {
      message = `🎂 ${birthdayName}'s birthday is tomorrow! Get ready to celebrate!`;
    } else {
      message = `📅 ${birthdayName}'s birthday is in ${daysUntil} days!`;
    }

    // Create notification payload
    const notification = {
      title: "Birthday Reminder",
      body: message,
      icon: "default",
      click_action: "FLUTTER_NOTIFICATION_CLICK",
    };

    const data = {
      birthdayId: birthdayId,
      userId: userId,
      daysUntil: daysUntil.toString(),
    };

    // Send notification using FCM
    // Note: You would typically store FCM tokens in Firestore
    // and send to specific users. For now, this demonstrates the structure.
    console.log(`Birthday reminder for ${birthdayName}: ${message}`);

    // Update last notification sent timestamp (optional)
    await db
      .collection("users")
      .doc(userId)
      .collection("birthdays")
      .doc(birthdayId)
      .update({
        lastNotificationSent: admin.firestore.FieldValue.serverTimestamp(),
      });
  } catch (error) {
    console.error(
      `Error sending reminder for ${birthdayName}:`,
      error
    );
  }
}

/**
 * Send FCM notification to user
 * This function sends notifications to specific user devices
 */
exports.sendBirthdayNotificationToUser = functions.https.onCall(
  async (data, context) => {
    // Verify user is authenticated
    if (!context.auth) {
      throw new functions.https.HttpsError(
        "unauthenticated",
        "User must be authenticated"
      );
    }

    const { userId, birthdayName, daysUntil, fcmToken } = data;

    // Verify user can only send notifications for themselves
    if (context.auth.uid !== userId) {
      throw new functions.https.HttpsError(
        "permission-denied",
        "User can only send notifications for themselves"
      );
    }

    try {
      if (!fcmToken) {
        console.log("No FCM token provided");
        return { success: false, message: "No FCM token available" };
      }

      let title = "Birthday Reminder";
      let body = "";

      if (daysUntil === 0) {
        body = `🎉 ${birthdayName}'s birthday is today!`;
      } else if (daysUntil === 1) {
        body = `🎂 ${birthdayName}'s birthday is tomorrow!`;
      } else {
        body = `📅 ${birthdayName}'s birthday is in ${daysUntil} days!`;
      }

      const message = {
        notification: { title, body },
        data: {
          birthdayName,
          daysUntil: daysUntil.toString(),
          userId,
        },
        token: fcmToken,
      };

      const response = await messaging.send(message);
      console.log("Notification sent successfully:", response);

      return { success: true, messageId: response };
    } catch (error) {
      console.error("Error sending notification:", error);
      throw new functions.https.HttpsError(
        "internal",
        `Failed to send notification: ${error.message}`
      );
    }
  }
);

/**
 * Cleanup function - delete user data when account is deleted
 */
exports.deleteUserData = functions.auth.user().onDelete(async (user) => {
  try {
    const userId = user.uid;

    // Delete user document and all subcollections
    const userRef = db.collection("users").doc(userId);

    // Delete birthdays
    const birthdaysSnapshot = await userRef.collection("birthdays").get();
    for (const doc of birthdaysSnapshot.docs) {
      await doc.ref.delete();
    }

    // Delete settings
    const settingsSnapshot = await userRef.collection("settings").get();
    for (const doc of settingsSnapshot.docs) {
      await doc.ref.delete();
    }

    // Delete user document
    await userRef.delete();

    console.log(`User data deleted for ${userId}`);
  } catch (error) {
    console.error(`Error deleting user data for ${user.uid}:`, error);
  }
});

/**
 * Create user profile on registration
 */
exports.createUserProfile = functions.auth.user().onCreate(async (user) => {
  try {
    const userId = user.uid;
    const email = user.email || "";
    const displayName = user.displayName || "User";

    await db.collection("users").doc(userId).set({
      email,
      fullName: displayName,
      photoUrl: user.photoURL || null,
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
      updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      emailVerified: user.emailVerified || false,
    });

    // Create default settings
    await db
      .collection("users")
      .doc(userId)
      .collection("settings")
      .doc("preferences")
      .set({
        darkModeEnabled: false,
        notificationsEnabled: true,
        reminderDaysBefore: 1,
        language: "en",
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      });

    console.log(`User profile created for ${userId}`);
  } catch (error) {
    console.error(`Error creating user profile for ${user.uid}:`, error);
  }
});
