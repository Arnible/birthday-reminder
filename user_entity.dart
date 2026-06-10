import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

// Domain Entity
class User extends Equatable {
  final String id;
  final String email;
  final String fullName;
  final String? photoUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool emailVerified;

  const User({
    required this.id,
    required this.email,
    required this.fullName,
    this.photoUrl,
    required this.createdAt,
    required this.updatedAt,
    this.emailVerified = false,
  });

  User copyWith({
    String? id,
    String? email,
    String? fullName,
    String? photoUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? emailVerified,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      photoUrl: photoUrl ?? this.photoUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      emailVerified: emailVerified ?? this.emailVerified,
    );
  }

  @override
  List<Object?> get props => [
        id,
        email,
        fullName,
        photoUrl,
        createdAt,
        updatedAt,
        emailVerified,
      ];
}

// Data Model for Firestore
class UserModel {
  final String id;
  final String email;
  final String fullName;
  final String? photoUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool emailVerified;

  UserModel({
    required this.id,
    required this.email,
    required this.fullName,
    this.photoUrl,
    required this.createdAt,
    required this.updatedAt,
    this.emailVerified = false,
  });

  // Convert to User entity
  User toEntity() => User(
        id: id,
        email: email,
        fullName: fullName,
        photoUrl: photoUrl,
        createdAt: createdAt,
        updatedAt: updatedAt,
        emailVerified: emailVerified,
      );

  // Convert from Firestore document
  factory UserModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data() ?? {};
    return UserModel(
      id: doc.id,
      email: data['email'] ?? '',
      fullName: data['fullName'] ?? '',
      photoUrl: data['photoUrl'],
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      emailVerified: data['emailVerified'] ?? false,
    );
  }

  // Convert to Firestore document
  Map<String, dynamic> toFirestore() => {
        'email': email,
        'fullName': fullName,
        'photoUrl': photoUrl,
        'createdAt': Timestamp.fromDate(createdAt),
        'updatedAt': Timestamp.fromDate(updatedAt),
        'emailVerified': emailVerified,
      };

  UserModel copyWith({
    String? id,
    String? email,
    String? fullName,
    String? photoUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? emailVerified,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      photoUrl: photoUrl ?? this.photoUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      emailVerified: emailVerified ?? this.emailVerified,
    );
  }
}

// User Settings Entity
class UserSettings extends Equatable {
  final String userId;
  final bool darkModeEnabled;
  final bool notificationsEnabled;
  final int reminderDaysBefore;
  final String language;
  final DateTime updatedAt;

  const UserSettings({
    required this.userId,
    this.darkModeEnabled = false,
    this.notificationsEnabled = true,
    this.reminderDaysBefore = 1,
    this.language = 'en',
    required this.updatedAt,
  });

  UserSettings copyWith({
    String? userId,
    bool? darkModeEnabled,
    bool? notificationsEnabled,
    int? reminderDaysBefore,
    String? language,
    DateTime? updatedAt,
  }) {
    return UserSettings(
      userId: userId ?? this.userId,
      darkModeEnabled: darkModeEnabled ?? this.darkModeEnabled,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      reminderDaysBefore: reminderDaysBefore ?? this.reminderDaysBefore,
      language: language ?? this.language,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        userId,
        darkModeEnabled,
        notificationsEnabled,
        reminderDaysBefore,
        language,
        updatedAt,
      ];
}

// User Settings Model for Firestore
class UserSettingsModel {
  final String userId;
  final bool darkModeEnabled;
  final bool notificationsEnabled;
  final int reminderDaysBefore;
  final String language;
  final DateTime updatedAt;

  UserSettingsModel({
    required this.userId,
    this.darkModeEnabled = false,
    this.notificationsEnabled = true,
    this.reminderDaysBefore = 1,
    this.language = 'en',
    required this.updatedAt,
  });

  // Convert to UserSettings entity
  UserSettings toEntity() => UserSettings(
        userId: userId,
        darkModeEnabled: darkModeEnabled,
        notificationsEnabled: notificationsEnabled,
        reminderDaysBefore: reminderDaysBefore,
        language: language,
        updatedAt: updatedAt,
      );

  // Convert from Firestore document
  factory UserSettingsModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data() ?? {};
    return UserSettingsModel(
      userId: doc.id,
      darkModeEnabled: data['darkModeEnabled'] ?? false,
      notificationsEnabled: data['notificationsEnabled'] ?? true,
      reminderDaysBefore: data['reminderDaysBefore'] ?? 1,
      language: data['language'] ?? 'en',
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  // Convert to Firestore document
  Map<String, dynamic> toFirestore() => {
        'darkModeEnabled': darkModeEnabled,
        'notificationsEnabled': notificationsEnabled,
        'reminderDaysBefore': reminderDaysBefore,
        'language': language,
        'updatedAt': Timestamp.fromDate(updatedAt),
      };

  UserSettingsModel copyWith({
    String? userId,
    bool? darkModeEnabled,
    bool? notificationsEnabled,
    int? reminderDaysBefore,
    String? language,
    DateTime? updatedAt,
  }) {
    return UserSettingsModel(
      userId: userId ?? this.userId,
      darkModeEnabled: darkModeEnabled ?? this.darkModeEnabled,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      reminderDaysBefore: reminderDaysBefore ?? this.reminderDaysBefore,
      language: language ?? this.language,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
