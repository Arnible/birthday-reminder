# Birthday Reminder 🎂

A production-ready Flutter mobile application for managing and remembering birthdays. Never miss an important celebration again!

## Features ✨

- **User Authentication**: Secure Firebase Authentication with email/password and password reset
- **Birthday Management**: Add, edit, delete, and manage birthdays with rich details
- **Smart Reminders**: Customizable reminder notifications (same day, 1 day, 3 days, 7 days before)
- **Calendar View**: Beautiful monthly calendar with birthday indicators
- **Search & Filter**: Find birthdays by name or relationship
- **User Profiles**: Manage your profile with picture upload capability
- **Dark Mode**: Built-in dark mode support with Material 3 design
- **Settings**: Customize notifications, reminders, and appearance
- **Cloud Sync**: Real-time data sync with Firebase Firestore
- **Contact Relationships**: Organize by Family, Friend, Church Member, Classmate, Workmate, or Other
- **Birthday Statistics**: View upcoming birthdays at a glance

## Project Structure

```
lib/
├── src/
│   ├── core/
│   │   ├── theme/
│   │   │   └── app_theme.dart
│   │   ├── constants/
│   │   │   └── app_constants.dart
│   │   └── utils/
│   │       ├── validators.dart
│   │       ├── date_utils.dart
│   │       └── extensions.dart
│   │
│   ├── config/
│   │   ├── app_config.dart
│   │   └── firebase_options.dart
│   │
│   ├── data/
│   │   ├── models/
│   │   │   ├── birthday_entity.dart
│   │   │   └── user_entity.dart
│   │   │
│   │   ├── repositories/
│   │   │   ├── birthday_repository.dart
│   │   │   └── user_repository.dart
│   │   │
│   │   └── services/
│   │       ├── authentication_service.dart
│   │       ├── firestore_service.dart
│   │       └── storage_service.dart
│   │
│   ├── routes/
│   │   └── app_router.dart
│   │
│   ├── features/
│   │   ├── authentication/
│   │   │   ├── providers/
│   │   │   ├── screens/
│   │   │   └── widgets/
│   │   │
│   │   ├── dashboard/
│   │   │   ├── providers/
│   │   │   ├── screens/
│   │   │   └── widgets/
│   │   │
│   │   ├── birthdays/
│   │   │   ├── providers/
│   │   │   ├── screens/
│   │   │   └── widgets/
│   │   │
│   │   ├── calendar/
│   │   │   ├── providers/
│   │   │   ├── screens/
│   │   │   └── widgets/
│   │   │
│   │   ├── profile/
│   │   │   ├── providers/
│   │   │   ├── screens/
│   │   │   └── widgets/
│   │   │
│   │   └── settings/
│   │       ├── providers/
│   │       ├── screens/
│   │       └── widgets/
│   │
│   └── main.dart
│
├── firebase_options.dart
├── firestore.rules
├── functions/
│   ├── index.js
│   └── package.json
│
└── assets/
    ├── images/
    ├── icons/
    └── fonts/
```

## Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart 3.0.0 or higher
- Firebase Account
- Android Studio or Xcode (for building on Android/iOS)
- Firebase CLI (for deployment)

## Installation

### 1. Clone the repository
```bash
git clone https://github.com/yourusername/birthday_reminder.git
cd birthday_reminder
```

### 2. Install Flutter dependencies
```bash
flutter pub get
```

### 3. Firebase Setup

#### Create a Firebase Project
1. Go to [Firebase Console](https://console.firebase.google.com)
2. Click "Create a new project"
3. Enter "Birthday Reminder" as project name
4. Enable Google Analytics (optional)

#### Configure Firebase for Flutter
```bash
# Install Firebase CLI if not already installed
npm install -g firebase-tools

# Login to Firebase
firebase login

# Configure Flutter with Firebase
flutterfire configure
```

Follow the prompts to:
- Select your Firebase project
- Generate configuration files for Android and iOS
- Enable Firebase services

#### Enable Firebase Services

In Firebase Console:

1. **Authentication**
   - Go to Authentication → Sign-in method
   - Enable Email/Password provider

2. **Firestore Database**
   - Create a Cloud Firestore database
   - Start in test mode (for development)
   - Deploy the Firestore rules from `firestore.rules`

3. **Cloud Storage**
   - Enable Cloud Storage
   - Deploy storage rules

4. **Cloud Messaging (FCM)**
   - Enable Firebase Cloud Messaging

5. **Cloud Functions**
   - Deploy the Cloud Functions from `functions/` directory

### 4. Update Android Configuration

Edit `android/app/build.gradle`:
```gradle
android {
    compileSdkVersion 34
    defaultConfig {
        minSdkVersion 21
        targetSdkVersion 34
    }
}
```

### 5. Update iOS Configuration

Edit `ios/Podfile`:
```ruby
post_install do |installer|
  installer.pods_project.targets.each do |target|
    flutter_additional_ios_build_settings(target)
    target.build_configurations.each do |config|
      config.build_settings['GCC_PREPROCESSOR_DEFINITIONS'] ||= [
        '$(inherited)',
        'PERMISSION_NOTIFICATIONS=1',
      ]
    end
  end
end
```

## Build Instructions

### Android
```bash
# Debug build
flutter run

# Release build
flutter build apk --release

# Build AAB for Play Store
flutter build appbundle --release
```

### iOS
```bash
# Debug build
flutter run

# Release build
flutter build ios --release
```

### Web (optional)
```bash
# Enable web support
flutter config --enable-web

# Build web
flutter build web --release
```

## Deployment

### Deploy to Google Play Store

1. Build release APK/AAB:
```bash
flutter build appbundle --release
```

2. Sign the bundle:
   - Follow Flutter signing documentation
   - Create a keystore if you don't have one

3. Upload to Google Play Console:
   - Go to Play Console
   - Create a new app
   - Upload signed bundle
   - Fill in app details and screenshots
   - Submit for review

### Deploy to Apple App Store

1. Build release for iOS:
```bash
flutter build ios --release
```

2. Archive the app in Xcode
3. Upload to App Store Connect
4. Fill in app details
5. Submit for review

### Deploy Cloud Functions

```bash
# Navigate to functions directory
cd functions

# Install dependencies
npm install

# Deploy to Firebase
firebase deploy --only functions
```

### Deploy Firestore Rules

```bash
firebase deploy --only firestore:rules
```

## Configuration

### Firebase Configuration
- Update `firebase_options.dart` with your Firebase project credentials
- This is auto-generated by `flutterfire configure`

### App Theme
Edit `src/core/theme/app_theme.dart` to customize:
- Colors and color schemes
- Typography
- Material 3 design tokens

### App Constants
Edit `src/config/app_config.dart` to configure:
- Notification settings
- Reminder options
- Relationship types
- Collection names

## Testing

### Run Unit Tests
```bash
flutter test
```

### Run Widget Tests
```bash
flutter test --tags widget
```

### Run Integration Tests
```bash
flutter test integration_test/
```

## Firebase Security Rules

### Firestore Rules
- Users can only access their own data
- Birthday documents must belong to the user
- Settings are private to each user

### Storage Rules
- Users can only upload to their own directory
- File size limits are enforced
- Delete operations are restricted to owners

## Troubleshooting

### Firebase Connection Issues
- Verify Firebase credentials in `firebase_options.dart`
- Check internet connection
- Ensure Firestore database is active

### Notification Issues
- Check notification permissions
- Verify FCM token is registered
- Check Cloud Functions logs

### Build Issues
- Run `flutter clean`
- Delete `pubspec.lock` and run `flutter pub get` again
- Update Android/iOS native dependencies

## Technologies Used

- **Flutter**: Cross-platform mobile development
- **Dart**: Programming language
- **Firebase**: Backend services
  - Authentication
  - Firestore Database
  - Cloud Storage
  - Cloud Messaging
  - Cloud Functions
- **Provider/Riverpod**: State management
- **Material 3**: Design system
- **Table Calendar**: Calendar UI component

## Architecture

This project follows **Clean Architecture** principles:

- **Domain Layer**: Contains entities and business logic
- **Data Layer**: Contains repositories and services
- **Presentation Layer**: Contains screens, widgets, and providers

### Design Patterns Used

- Repository Pattern
- Dependency Injection
- Provider Pattern (for state management)
- Singleton Pattern (for services)

## Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support, email support@birthdayreminder.com or open an issue on GitHub.

## Roadmap

- [ ] Export birthdays to CSV
- [ ] Import contacts from phone
- [ ] Birthday statistics dashboard
- [ ] Organization/team mode
- [ ] Multi-user support
- [ ] Admin dashboard
- [ ] SMS and Email integration
- [ ] Social sharing features
- [ ] Localization (multiple languages)
- [ ] Offline support

## Changelog

### Version 1.0.0
- Initial release
- Core features: authentication, birthday management, calendar, reminders
- Firebase integration
- Dark mode support

## Authors

- Marcus - Initial development

---

**Made with ❤️ for celebrating life's important moments**
