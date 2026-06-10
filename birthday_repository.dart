import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/birthday_entity.dart';
import '../services/firestore_service.dart';

// Birthday Repository
class BirthdayRepository {
  final FirestoreService _firestoreService;

  BirthdayRepository(this._firestoreService);

  // Add birthday
  Future<String> addBirthday({
    required String userId,
    required String name,
    required String email,
    required String phone,
    required DateTime dateOfBirth,
    required String relationship,
    String? notes,
    String? photoUrl,
    int? reminderDaysBefore,
  }) async {
    try {
      final model = BirthdayModel(
        id: '',
        userId: userId,
        name: name,
        email: email,
        phone: phone,
        dateOfBirth: dateOfBirth,
        relationship: relationship,
        notes: notes,
        photoUrl: photoUrl,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        reminderDaysBefore: reminderDaysBefore ?? 1,
        isArchived: false,
      );

      final docRef = await _firestoreService.addBirthday(
        userId: userId,
        birthdayData: model.toFirestore(),
      );

      return docRef.id;
    } catch (e) {
      throw _handleException(e);
    }
  }

  // Get birthday
  Future<Birthday?> getBirthday({
    required String userId,
    required String birthdayId,
  }) async {
    try {
      final doc = await _firestoreService.getBirthday(
        userId: userId,
        birthdayId: birthdayId,
      );

      if (doc.exists) {
        return BirthdayModel.fromFirestore(doc).toEntity();
      }
      return null;
    } catch (e) {
      throw _handleException(e);
    }
  }

  // Get all birthdays
  Future<List<Birthday>> getAllBirthdays(String userId) async {
    try {
      final snapshot = await _firestoreService.getAllBirthdays(userId);
      return snapshot.docs
          .map((doc) => BirthdayModel.fromFirestore(doc).toEntity())
          .toList();
    } catch (e) {
      throw _handleException(e);
    }
  }

  // Stream birthdays
  Stream<List<Birthday>> streamBirthdays(String userId) {
    try {
      return _firestoreService.streamBirthdays(userId).map((snapshot) {
        return snapshot.docs
            .map((doc) => BirthdayModel.fromFirestore(doc).toEntity())
            .toList();
      });
    } catch (e) {
      throw _handleException(e);
    }
  }

  // Get birthdays by relationship
  Future<List<Birthday>> getBirthdaysByRelationship({
    required String userId,
    required String relationship,
  }) async {
    try {
      final snapshot = await _firestoreService.getBirthdaysByRelationship(
        userId: userId,
        relationship: relationship,
      );

      return snapshot.docs
          .map((doc) => BirthdayModel.fromFirestore(doc).toEntity())
          .toList();
    } catch (e) {
      throw _handleException(e);
    }
  }

  // Search birthdays
  Future<List<Birthday>> searchBirthdays({
    required String userId,
    required String searchTerm,
  }) async {
    try {
      if (searchTerm.isEmpty) {
        return await getAllBirthdays(userId);
      }

      final snapshot = await _firestoreService.searchBirthdays(
        userId: userId,
        searchTerm: searchTerm.toLowerCase(),
      );

      return snapshot.docs
          .map((doc) => BirthdayModel.fromFirestore(doc).toEntity())
          .toList();
    } catch (e) {
      throw _handleException(e);
    }
  }

  // Get upcoming birthdays
  Future<List<Birthday>> getUpcomingBirthdays(String userId) async {
    try {
      final all = await getAllBirthdays(userId);
      final upcoming =
          all.where((birthday) => birthday.isUpcomingBirthday).toList();
      upcoming.sort((a, b) => a.daysUntilBirthday.compareTo(b.daysUntilBirthday));
      return upcoming;
    } catch (e) {
      throw _handleException(e);
    }
  }

  // Get birthdays for a specific month
  Future<List<Birthday>> getBirthdaysForMonth(
      String userId, int month, int year) async {
    try {
      final all = await getAllBirthdays(userId);
      return all.where((birthday) {
        final dob = birthday.dateOfBirth;
        // Create the birthday date for this year
        final birthdayThisYear = DateTime(year, dob.month, dob.day);
        return birthdayThisYear.month == month;
      }).toList();
    } catch (e) {
      throw _handleException(e);
    }
  }

  // Get birthdays for a specific date
  Future<List<Birthday>> getBirthdaysForDate(String userId, DateTime date) async {
    try {
      final all = await getAllBirthdays(userId);
      return all.where((birthday) {
        final dob = birthday.dateOfBirth;
        return dob.month == date.month && dob.day == date.day;
      }).toList();
    } catch (e) {
      throw _handleException(e);
    }
  }

  // Update birthday
  Future<void> updateBirthday({
    required String userId,
    required String birthdayId,
    String? name,
    String? email,
    String? phone,
    DateTime? dateOfBirth,
    String? relationship,
    String? notes,
    String? photoUrl,
    int? reminderDaysBefore,
  }) async {
    try {
      final data = <String, dynamic>{};

      if (name != null) data['name'] = name;
      if (email != null) data['email'] = email;
      if (phone != null) data['phone'] = phone;
      if (dateOfBirth != null) data['dateOfBirth'] = dateOfBirth;
      if (relationship != null) data['relationship'] = relationship;
      if (notes != null) data['notes'] = notes;
      if (photoUrl != null) data['photoUrl'] = photoUrl;
      if (reminderDaysBefore != null) data['reminderDaysBefore'] = reminderDaysBefore;

      if (data.isNotEmpty) {
        await _firestoreService.updateBirthday(
          userId: userId,
          birthdayId: birthdayId,
          data: data,
        );
      }
    } catch (e) {
      throw _handleException(e);
    }
  }

  // Delete birthday
  Future<void> deleteBirthday({
    required String userId,
    required String birthdayId,
  }) async {
    try {
      await _firestoreService.deleteBirthday(
        userId: userId,
        birthdayId: birthdayId,
      );
    } catch (e) {
      throw _handleException(e);
    }
  }

  // Archive birthday
  Future<void> archiveBirthday({
    required String userId,
    required String birthdayId,
  }) async {
    try {
      await _firestoreService.archiveBirthday(
        userId: userId,
        birthdayId: birthdayId,
      );
    } catch (e) {
      throw _handleException(e);
    }
  }

  String _handleException(dynamic exception) {
    if (exception is FirebaseException) {
      return exception.message ?? 'An error occurred while managing birthdays.';
    }
    return 'An error occurred while managing birthdays.';
  }
}

// Birthday Repository Provider
final birthdayRepositoryProvider = Provider<BirthdayRepository>((ref) {
  final firestoreService = ref.watch(firestoreServiceProvider);
  return BirthdayRepository(firestoreService);
});

// Get all birthdays provider
final allBirthdaysProvider = FutureProvider.family<List<Birthday>, String>((ref, userId) async {
  final repository = ref.watch(birthdayRepositoryProvider);
  return repository.getAllBirthdays(userId);
});

// Stream birthdays provider
final birthdaysStreamProvider = StreamProvider.family<List<Birthday>, String>((ref, userId) {
  final repository = ref.watch(birthdayRepositoryProvider);
  return repository.streamBirthdays(userId);
});

// Get upcoming birthdays provider
final upcomingBirthdaysProvider =
    FutureProvider.family<List<Birthday>, String>((ref, userId) async {
  final repository = ref.watch(birthdayRepositoryProvider);
  return repository.getUpcomingBirthdays(userId);
});

// Get birthdays for month provider
final birthdaysForMonthProvider = FutureProvider.family<List<Birthday>, (String, int, int)>(
    (ref, params) async {
  final repository = ref.watch(birthdayRepositoryProvider);
  return repository.getBirthdaysForMonth(params.$1, params.$2, params.$3);
});

// Get birthdays for date provider
final birthdaysForDateProvider = FutureProvider.family<List<Birthday>, (String, DateTime)>(
    (ref, params) async {
  final repository = ref.watch(birthdayRepositoryProvider);
  return repository.getBirthdaysForDate(params.$1, params.$2);
});
