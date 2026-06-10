import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Firebase Storage instance provider
final firebaseStorageProvider = Provider<FirebaseStorage>((ref) {
  return FirebaseStorage.instance;
});

// Storage Service
class StorageService {
  final FirebaseStorage _storage;

  StorageService(this._storage);

  // Upload profile picture
  Future<String> uploadProfilePicture({
    required String userId,
    required File imageFile,
  }) async {
    try {
      final ref = _storage.ref().child('users/$userId/profile_picture.jpg');
      await ref.putFile(imageFile);
      final url = await ref.getDownloadURL();
      return url;
    } catch (e) {
      throw _handleStorageException(e);
    }
  }

  // Upload birthday picture
  Future<String> uploadBirthdayPicture({
    required String userId,
    required String birthdayId,
    required File imageFile,
  }) async {
    try {
      final ref = _storage
          .ref()
          .child('users/$userId/birthdays/$birthdayId/picture.jpg');
      await ref.putFile(imageFile);
      final url = await ref.getDownloadURL();
      return url;
    } catch (e) {
      throw _handleStorageException(e);
    }
  }

  // Delete profile picture
  Future<void> deleteProfilePicture(String userId) async {
    try {
      final ref = _storage.ref().child('users/$userId/profile_picture.jpg');
      await ref.delete();
    } catch (e) {
      if (e.toString().contains('not-found')) {
        // File doesn't exist, which is fine
        return;
      }
      throw _handleStorageException(e);
    }
  }

  // Delete birthday picture
  Future<void> deleteBirthdayPicture({
    required String userId,
    required String birthdayId,
  }) async {
    try {
      final ref = _storage
          .ref()
          .child('users/$userId/birthdays/$birthdayId/picture.jpg');
      await ref.delete();
    } catch (e) {
      if (e.toString().contains('not-found')) {
        // File doesn't exist, which is fine
        return;
      }
      throw _handleStorageException(e);
    }
  }

  // Delete all files for a birthday
  Future<void> deleteBirthdayFolder({
    required String userId,
    required String birthdayId,
  }) async {
    try {
      final ref = _storage
          .ref()
          .child('users/$userId/birthdays/$birthdayId');
      final listResult = await ref.listAll();

      for (var file in listResult.items) {
        await file.delete();
      }
    } catch (e) {
      if (e.toString().contains('not-found')) {
        // Folder doesn't exist, which is fine
        return;
      }
      throw _handleStorageException(e);
    }
  }

  // Delete all files for a user
  Future<void> deleteUserFolder(String userId) async {
    try {
      final ref = _storage.ref().child('users/$userId');
      final listResult = await ref.listAll();

      for (var file in listResult.items) {
        await file.delete();
      }

      // Delete subdirectories
      for (var prefix in listResult.prefixes) {
        await _deletePrefix(prefix);
      }
    } catch (e) {
      if (e.toString().contains('not-found')) {
        // Folder doesn't exist, which is fine
        return;
      }
      throw _handleStorageException(e);
    }
  }

  // Helper to delete directory prefix
  Future<void> _deletePrefix(Reference reference) async {
    try {
      final listResult = await reference.listAll();

      for (var file in listResult.items) {
        await file.delete();
      }

      for (var prefix in listResult.prefixes) {
        await _deletePrefix(prefix);
      }
    } catch (e) {
      // Ignore errors during recursive deletion
    }
  }

  // Get file size
  Future<int> getFileSize({
    required String userId,
    required String birthdayId,
    required String fileName,
  }) async {
    try {
      final ref = _storage
          .ref()
          .child('users/$userId/birthdays/$birthdayId/$fileName');
      final metadata = await ref.getMetadata();
      return metadata.size ?? 0;
    } catch (e) {
      throw _handleStorageException(e);
    }
  }

  String _handleStorageException(dynamic exception) {
    if (exception is FirebaseException) {
      switch (exception.code) {
        case 'object-not-found':
          return 'The requested file does not exist.';
        case 'bucket-not-found':
          return 'The storage bucket does not exist.';
        case 'project-not-found':
          return 'The project does not have a storage bucket.';
        case 'quota-exceeded':
          return 'Storage quota has been exceeded.';
        case 'unauthenticated':
          return 'You must be authenticated to access storage.';
        case 'unauthorized':
          return 'You do not have permission to access storage.';
        case 'retry-limit-exceeded':
          return 'The operation exceeded the maximum retry limit.';
        case 'invalid-checksum':
          return 'The file checksum does not match.';
        case 'canceled':
          return 'The operation was cancelled.';
        default:
          return exception.message ?? 'An error occurred while managing files.';
      }
    }
    return 'An error occurred while managing files.';
  }
}

// Storage Service Provider
final storageServiceProvider = Provider<StorageService>((ref) {
  final storage = ref.watch(firebaseStorageProvider);
  return StorageService(storage);
});
