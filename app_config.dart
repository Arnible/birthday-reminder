import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class AppConfig {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  // Initialize local notifications
  static Future<void> initLocalNotifications() async {
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    final DarwinInitializationSettings iOSSettings =
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
      onDidReceiveLocalNotification: _onDidReceiveLocalNotification,
    );

    final InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iOSSettings,
    );

    await _notificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onDidReceiveNotificationResponse,
      onDidReceiveBackgroundNotificationResponse:
          _onDidReceiveBackgroundNotificationResponse,
    );

    // Request permissions
    await _requestNotificationPermissions();
  }

  // Request notification permissions
  static Future<bool> _requestNotificationPermissions() async {
    final bool? result =
        await _notificationsPlugin.resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>()?.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );

    return result ?? false;
  }

  // Handle foreground notification
  static void _onDidReceiveLocalNotification(
    int id,
    String? title,
    String? body,
    String? payload,
  ) {
    // Handle foreground notification
  }

  // Handle notification response (when tapped)
  static void _onDidReceiveNotificationResponse(
    NotificationResponse notificationResponse,
  ) {
    // Handle notification tap
    final String? payload = notificationResponse.payload;
    // Navigate to relevant screen based on payload
  }

  // Handle background notification response
  @pragma('vm:entry-point')
  static void _onDidReceiveBackgroundNotificationResponse(
    NotificationResponse notificationResponse,
  ) {
    // Handle background notification
  }

  // Show birthday reminder notification
  static Future<void> showBirthdayReminder({
    required int id,
    required String name,
    required String daysUntil,
  }) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'birthday_reminders',
      'Birthday Reminders',
      channelDescription: 'Notifications for upcoming birthdays',
      importance: Importance.high,
      priority: Priority.high,
      ticker: 'Birthday Reminder',
    );

    const DarwinNotificationDetails iOSDetails =
        DarwinNotificationDetails(
          presentSound: true,
          presentBadge: true,
          presentAlert: true,
        );

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iOSDetails,
    );

    await _notificationsPlugin.show(
      id,
      "Birthday Reminder",
      "$name's birthday is $daysUntil! 🎂",
      notificationDetails,
      payload: 'birthday_$id',
    );
  }

  // Schedule birthday reminder notification
  static Future<void> scheduleBirthdayReminder({
    required int id,
    required String name,
    required DateTime scheduleTime,
  }) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'birthday_reminders',
      'Birthday Reminders',
      channelDescription: 'Notifications for upcoming birthdays',
      importance: Importance.high,
      priority: Priority.high,
      ticker: 'Birthday Reminder',
    );

    const DarwinNotificationDetails iOSDetails =
        DarwinNotificationDetails(
          presentSound: true,
          presentBadge: true,
          presentAlert: true,
        );

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iOSDetails,
    );

    await _notificationsPlugin.zonedSchedule(
      id,
      "Birthday Reminder",
      "$name's birthday is tomorrow! 🎂",
      scheduleTime,
      notificationDetails,
      androidAllowWhileIdle: true,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      payload: 'birthday_$id',
    );
  }

  // Cancel notification
  static Future<void> cancelNotification(int id) async {
    await _notificationsPlugin.cancel(id);
  }

  // Cancel all notifications
  static Future<void> cancelAllNotifications() async {
    await _notificationsPlugin.cancelAll();
  }

  // App constants
  static const String appName = 'Birthday Reminder';
  static const String appVersion = '1.0.0';

  // Firestore collection names
  static const String usersCollection = 'users';
  static const String birthdaysCollection = 'birthdays';
  static const String settingsCollection = 'settings';

  // Notification reminder options (in days)
  static const List<int> reminderOptions = [0, 1, 3, 7];
  static const Map<int, String> reminderLabels = {
    0: 'Same Day',
    1: '1 Day Before',
    3: '3 Days Before',
    7: '7 Days Before',
  };

  // Relationship types
  static const List<String> relationshipTypes = [
    'Family',
    'Friend',
    'Church Member',
    'Classmate',
    'Workmate',
    'Other',
  ];

  static const Map<String, String> relationshipIcons = {
    'Family': '👨‍👩‍👧‍👦',
    'Friend': '👫',
    'Church Member': '⛪',
    'Classmate': '🎓',
    'Workmate': '👔',
    'Other': '👤',
  };
}
