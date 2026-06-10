import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

// Domain Entity
class Birthday extends Equatable {
  final String id;
  final String userId;
  final String name;
  final String email;
  final String phone;
  final DateTime dateOfBirth;
  final String relationship;
  final String? notes;
  final String? photoUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int? reminderDaysBefore;
  final bool isArchived;

  const Birthday({
    required this.id,
    required this.userId,
    required this.name,
    required this.email,
    required this.phone,
    required this.dateOfBirth,
    required this.relationship,
    this.notes,
    this.photoUrl,
    required this.createdAt,
    required this.updatedAt,
    this.reminderDaysBefore,
    this.isArchived = false,
  });

  // Getters for convenience
  int get ageYears {
    final now = DateTime.now();
    int age = now.year - dateOfBirth.year;
    if (now.month < dateOfBirth.month ||
        (now.month == dateOfBirth.month && now.day < dateOfBirth.day)) {
      age--;
    }
    return age;
  }

  int get daysUntilBirthday {
    final now = DateTime.now();
    final nextBirthday = DateTime(
      now.year,
      dateOfBirth.month,
      dateOfBirth.day,
    );

    if (nextBirthday.isBefore(now)) {
      return DateTime(now.year + 1, dateOfBirth.month, dateOfBirth.day)
          .difference(now)
          .inDays;
    }

    return nextBirthday.difference(now).inDays;
  }

  String get birthdayStatus {
    final days = daysUntilBirthday;
    if (days == 0) {
      return 'Today! 🎉';
    } else if (days == 1) {
      return 'Tomorrow';
    } else if (days <= 7) {
      return 'In $days days';
    } else if (days <= 30) {
      return 'In ${(days / 7).ceil()} weeks';
    } else {
      return 'In ${(days / 30).ceil()} months';
    }
  }

  bool get isUpcomingBirthday {
    return daysUntilBirthday <= 30;
  }

  bool get isBirthdayToday {
    final now = DateTime.now();
    return now.month == dateOfBirth.month && now.day == dateOfBirth.day;
  }

  Birthday copyWith({
    String? id,
    String? userId,
    String? name,
    String? email,
    String? phone,
    DateTime? dateOfBirth,
    String? relationship,
    String? notes,
    String? photoUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? reminderDaysBefore,
    bool? isArchived,
  }) {
    return Birthday(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      relationship: relationship ?? this.relationship,
      notes: notes ?? this.notes,
      photoUrl: photoUrl ?? this.photoUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      reminderDaysBefore: reminderDaysBefore ?? this.reminderDaysBefore,
      isArchived: isArchived ?? this.isArchived,
    );
  }

  @override
  List<Object?> get props => [
        id,
        userId,
        name,
        email,
        phone,
        dateOfBirth,
        relationship,
        notes,
        photoUrl,
        createdAt,
        updatedAt,
        reminderDaysBefore,
        isArchived,
      ];
}

// Data Model for Firestore
class BirthdayModel {
  final String id;
  final String userId;
  final String name;
  final String email;
  final String phone;
  final DateTime dateOfBirth;
  final String relationship;
  final String? notes;
  final String? photoUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int? reminderDaysBefore;
  final bool isArchived;

  BirthdayModel({
    required this.id,
    required this.userId,
    required this.name,
    required this.email,
    required this.phone,
    required this.dateOfBirth,
    required this.relationship,
    this.notes,
    this.photoUrl,
    required this.createdAt,
    required this.updatedAt,
    this.reminderDaysBefore,
    this.isArchived = false,
  });

  // Convert to Birthday entity
  Birthday toEntity() => Birthday(
        id: id,
        userId: userId,
        name: name,
        email: email,
        phone: phone,
        dateOfBirth: dateOfBirth,
        relationship: relationship,
        notes: notes,
        photoUrl: photoUrl,
        createdAt: createdAt,
        updatedAt: updatedAt,
        reminderDaysBefore: reminderDaysBefore,
        isArchived: isArchived,
      );

  // Convert from Firestore document
  factory BirthdayModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data() ?? {};
    return BirthdayModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      phone: data['phone'] ?? '',
      dateOfBirth: (data['dateOfBirth'] as Timestamp).toDate(),
      relationship: data['relationship'] ?? 'Other',
      notes: data['notes'],
      photoUrl: data['photoUrl'],
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
      reminderDaysBefore: data['reminderDaysBefore'] as int?,
      isArchived: data['isArchived'] ?? false,
    );
  }

  // Convert to Firestore document
  Map<String, dynamic> toFirestore() => {
        'userId': userId,
        'name': name,
        'email': email,
        'phone': phone,
        'dateOfBirth': Timestamp.fromDate(dateOfBirth),
        'relationship': relationship,
        'notes': notes,
        'photoUrl': photoUrl,
        'createdAt': Timestamp.fromDate(createdAt),
        'updatedAt': Timestamp.fromDate(updatedAt),
        'reminderDaysBefore': reminderDaysBefore,
        'isArchived': isArchived,
      };

  BirthdayModel copyWith({
    String? id,
    String? userId,
    String? name,
    String? email,
    String? phone,
    DateTime? dateOfBirth,
    String? relationship,
    String? notes,
    String? photoUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? reminderDaysBefore,
    bool? isArchived,
  }) {
    return BirthdayModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      relationship: relationship ?? this.relationship,
      notes: notes ?? this.notes,
      photoUrl: photoUrl ?? this.photoUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      reminderDaysBefore: reminderDaysBefore ?? this.reminderDaysBefore,
      isArchived: isArchived ?? this.isArchived,
    );
  }
}
