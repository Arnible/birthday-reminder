import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user_entity.dart';
import '../services/firestore_service.dart';

// User Repository
class UserRepository {
  final FirestoreService _firestoreService;

  UserRepository(this._firestoreService);

  // Create user
  Future<void> createUser({
    required String userId,
    required String email,
    required String fullName,
    String? photoUrl,
  }) async {
    try {
      await _firestoreService.createUser(
        userId: userId,
        email: email,
        fullName: fullName,
        photoUrl: photoUrl,
      );
    } catch (e) {
      throw _handleException(e);
    }
  }

  // Get user
  Future<User?> getUser(String userId) async {
    try {
      final doc = await _firestoreService.getUser(userId);
      if (doc.exists) {
        return UserModel.fromFirestore(doc).toEntity();
      }
      return null;
    } catch (e) {
      throw _handleException(e);
    }
  }

  // Update user
  Future<void> updateUser({
    required String userId,
    String? fullName,
    String? photoUrl,
  }) async {
    try {
      final data = <String, dynamic>{};

      if (fullName != null) data['fullName'] = fullName;
      if (photoUrl != null) data['photoUrl'] = photoUrl;

      if (data.isNotEmpty) {
        await _firestoreService.updateUser(userId: userId, data: data);
      }
    } catch (e) {
      throw _handleException(e);
    }
  }

  // Update email
  Future<void> updateEmail({
    required String userId,
    required String newEmail,
  }) async {
    try {
      await _firestoreService.updateUser(
        userId: userId,
        data: {'email': newEmail},
      );
    } catch (e) {
      throw _handleException(e);
    }
  }

  // Get user settings
  Future<UserSettings?> getUserSettings(String userId) async {
    try {
      final doc = await _firestoreService.getUserSettings(userId);
      if (doc.exists) {
        return UserSettingsModel.fromFirestore(doc).toEntity();
      }
      // Return default settings if document doesn't exist
      return UserSettings(
        userId: userId,
        updatedAt: DateTime.now(),
      );
    } catch (e) {
      throw _handleException(e);
    }
  }

  // Stream user settings
  Stream<UserSettings?> streamUserSettings(String userId) {
    try {
      return _firestoreService.streamUserSettings(userId).map((doc) {
        if (doc.exists) {
          return UserSettingsModel.fromFirestore(doc).toEntity();
        }
        return UserSettings(
          userId: userId,
          updatedAt: DateTime.now(),
        );
      });
    } catch (e) {
      throw _handleException(e);
    }
  }

  // Update user settings
  Future<void> updateUserSettings({
    required String userId,
    bool? darkModeEnabled,
    bool? notificationsEnabled,
    int? reminderDaysBefore,
    String? language,
  }) async {
    try {
      final settings = <String, dynamic>{};

      if (darkModeEnabled != null) settings['darkModeEnabled'] = darkModeEnabled;
      if (notificationsEnabled != null) settings['notificationsEnabled'] = notificationsEnabled;
      if (reminderDaysBefore != null) settings['reminderDaysBefore'] = reminderDaysBefore;
      if (language != null) settings['language'] = language;

      if (settings.isNotEmpty) {
        await _firestoreService.updateUserSettings(
          userId: userId,
          settings: settings,
        );
      }
    } catch (e) {
      throw _handleException(e);
    }
  }

  // Delete user and all data
  Future<void> deleteUserData(String userId) async {
    try {
      await _firestoreService.deleteUserData(userId);
    } catch (e) {
      throw _handleException(e);
    }
  }

  String _handleException(dynamic exception) {
    if (exception is FirebaseException) {
      return exception.message ?? 'An error occurred while managing user data.';
    }
    return 'An error occurred while managing user data.';
  }
}

// User Repository Provider
final userRepositoryProvider = Provider<UserRepository>((ref) {
  final firestoreService = ref.watch(firestoreServiceProvider);
  return UserRepository(firestoreService);
});

// Get user provider
final userProvider = FutureProvider.family<User?, String>((ref, userId) async {
  final repository = ref.watch(userRepositoryProvider);
  return repository.getUser(userId);
});

// Stream user provider
final userStreamProvider = StreamProvider.family<User?, String>((ref, userId) async* {
  final repository = ref.watch(userRepositoryProvider);
  final user = await repository.getUser(userId);
  yield user;
});

// Get user settings provider
final userSettingsProvider = FutureProvider.family<UserSettings?, String>((ref, userId) async {
  final repository = ref.watch(userRepositoryProvider);
  return repository.getUserSettings(userId);
});

// Stream user settings provider
final userSettingsStreamProvider = StreamProvider.family<UserSettings?, String>((ref, userId) {
  final repository = ref.watch(userRepositoryProvider);
  return repository.streamUserSettings(userId);
});
