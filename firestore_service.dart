import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Firestore instance provider
final firestoreProvider = Provider<FirebaseFirestore>((ref) {
  return FirebaseFirestore.instance;
});

// Firestore Service
class FirestoreService {
  final FirebaseFirestore _firestore;

  FirestoreService(this._firestore);

  // User collection reference
  CollectionReference<Map<String, dynamic>> get usersCollection =>
      _firestore.collection('users');

  // Get user document reference
  DocumentReference<Map<String, dynamic>> getUserDoc(String userId) =>
      usersCollection.doc(userId);

  // Get birthdays subcollection
  CollectionReference<Map<String, dynamic>> getBirthdaysCollection(
      String userId) =>
      getUserDoc(userId).collection('birthdays');

  // Get user settings document
  DocumentReference<Map<String, dynamic>> getUserSettingsDoc(String userId) =>
      getUserDoc(userId).collection('settings').doc('preferences');

  // Create user document
  Future<void> createUser({
    required String userId,
    required String email,
    required String fullName,
    String? photoUrl,
  }) async {
    try {
      await getUserDoc(userId).set({
        'email': email,
        'fullName': fullName,
        'photoUrl': photoUrl,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
        'emailVerified': false,
      });
    } catch (e) {
      throw _handleFirestoreException(e);
    }
  }

  // Get user
  Future<DocumentSnapshot<Map<String, dynamic>>> getUser(String userId) async {
    try {
      return await getUserDoc(userId).get();
    } catch (e) {
      throw _handleFirestoreException(e);
    }
  }

  // Update user
  Future<void> updateUser({
    required String userId,
    required Map<String, dynamic> data,
  }) async {
    try {
      data['updatedAt'] = FieldValue.serverTimestamp();
      await getUserDoc(userId).update(data);
    } catch (e) {
      throw _handleFirestoreException(e);
    }
  }

  // Add birthday
  Future<DocumentReference<Map<String, dynamic>>> addBirthday({
    required String userId,
    required Map<String, dynamic> birthdayData,
  }) async {
    try {
      birthdayData['userId'] = userId;
      birthdayData['createdAt'] = FieldValue.serverTimestamp();
      birthdayData['updatedAt'] = FieldValue.serverTimestamp();

      return await getBirthdaysCollection(userId).add(birthdayData);
    } catch (e) {
      throw _handleFirestoreException(e);
    }
  }

  // Get birthday
  Future<DocumentSnapshot<Map<String, dynamic>>> getBirthday({
    required String userId,
    required String birthdayId,
  }) async {
    try {
      return await getBirthdaysCollection(userId).doc(birthdayId).get();
    } catch (e) {
      throw _handleFirestoreException(e);
    }
  }

  // Get all birthdays for user
  Future<QuerySnapshot<Map<String, dynamic>>> getAllBirthdays(
      String userId) async {
    try {
      return await getBirthdaysCollection(userId)
          .where('isArchived', isEqualTo: false)
          .orderBy('dateOfBirth')
          .get();
    } catch (e) {
      throw _handleFirestoreException(e);
    }
  }

  // Stream all birthdays
  Stream<QuerySnapshot<Map<String, dynamic>>> streamBirthdays(
      String userId) {
    try {
      return getBirthdaysCollection(userId)
          .where('isArchived', isEqualTo: false)
          .orderBy('dateOfBirth')
          .snapshots();
    } catch (e) {
      throw _handleFirestoreException(e);
    }
  }

  // Get birthdays by relationship
  Future<QuerySnapshot<Map<String, dynamic>>> getBirthdaysByRelationship({
    required String userId,
    required String relationship,
  }) async {
    try {
      return await getBirthdaysCollection(userId)
          .where('relationship', isEqualTo: relationship)
          .where('isArchived', isEqualTo: false)
          .orderBy('dateOfBirth')
          .get();
    } catch (e) {
      throw _handleFirestoreException(e);
    }
  }

  // Search birthdays by name
  Future<QuerySnapshot<Map<String, dynamic>>> searchBirthdays({
    required String userId,
    required String searchTerm,
  }) async {
    try {
      return await getBirthdaysCollection(userId)
          .where('isArchived', isEqualTo: false)
          .orderBy('name')
          .startAt([searchTerm])
          .endAt(['$searchTerm\uf8ff'])
          .get();
    } catch (e) {
      throw _handleFirestoreException(e);
    }
  }

  // Update birthday
  Future<void> updateBirthday({
    required String userId,
    required String birthdayId,
    required Map<String, dynamic> data,
  }) async {
    try {
      data['updatedAt'] = FieldValue.serverTimestamp();
      await getBirthdaysCollection(userId).doc(birthdayId).update(data);
    } catch (e) {
      throw _handleFirestoreException(e);
    }
  }

  // Delete birthday
  Future<void> deleteBirthday({
    required String userId,
    required String birthdayId,
  }) async {
    try {
      await getBirthdaysCollection(userId).doc(birthdayId).delete();
    } catch (e) {
      throw _handleFirestoreException(e);
    }
  }

  // Archive birthday
  Future<void> archiveBirthday({
    required String userId,
    required String birthdayId,
  }) async {
    try {
      await updateBirthday(
        userId: userId,
        birthdayId: birthdayId,
        data: {'isArchived': true},
      );
    } catch (e) {
      throw _handleFirestoreException(e);
    }
  }

  // Get user settings
  Future<DocumentSnapshot<Map<String, dynamic>>> getUserSettings(
      String userId) async {
    try {
      return await getUserSettingsDoc(userId).get();
    } catch (e) {
      throw _handleFirestoreException(e);
    }
  }

  // Stream user settings
  Stream<DocumentSnapshot<Map<String, dynamic>>> streamUserSettings(
      String userId) {
    try {
      return getUserSettingsDoc(userId).snapshots();
    } catch (e) {
      throw _handleFirestoreException(e);
    }
  }

  // Update user settings
  Future<void> updateUserSettings({
    required String userId,
    required Map<String, dynamic> settings,
  }) async {
    try {
      settings['updatedAt'] = FieldValue.serverTimestamp();
      await getUserSettingsDoc(userId).set(settings, SetOptions(merge: true));
    } catch (e) {
      throw _handleFirestoreException(e);
    }
  }

  // Delete user and all their data
  Future<void> deleteUserData(String userId) async {
    try {
      final birthdaysCollection = getBirthdaysCollection(userId);
      final birthdayDocs = await birthdaysCollection.get();

      // Delete all birthdays
      for (var doc in birthdayDocs.docs) {
        await doc.reference.delete();
      }

      // Delete settings
      await getUserSettingsDoc(userId).delete();

      // Delete user document
      await getUserDoc(userId).delete();
    } catch (e) {
      throw _handleFirestoreException(e);
    }
  }

  // Handle Firestore exceptions
  String _handleFirestoreException(dynamic exception) {
    if (exception is FirebaseException) {
      switch (exception.code) {
        case 'permission-denied':
          return 'You do not have permission to perform this action.';
        case 'not-found':
          return 'The requested document was not found.';
        case 'already-exists':
          return 'The document already exists.';
        case 'invalid-argument':
          return 'Invalid argument provided.';
        case 'deadline-exceeded':
          return 'The operation timed out.';
        case 'unavailable':
          return 'The service is currently unavailable.';
        default:
          return exception.message ?? 'An unknown error occurred.';
      }
    }
    return 'An error occurred while accessing the database.';
  }
}

// Firestore Service Provider
final firestoreServiceProvider = Provider<FirestoreService>((ref) {
  final firestore = ref.watch(firestoreProvider);
  return FirestoreService(firestore);
});
