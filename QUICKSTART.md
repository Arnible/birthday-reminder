# Quick Start Guide

Get Birthday Reminder running in 5 minutes!

## Prerequisites

- ✅ Flutter 3.0+ installed
- ✅ Dart 3.0+ installed
- ✅ Android Studio or Xcode
- ✅ Google account for Firebase
- ✅ A connected device or emulator

## Step-by-Step Setup

### 1. Clone & Install (2 minutes)

```bash
# Clone the repository
git clone https://github.com/yourusername/birthday_reminder.git
cd birthday_reminder

# Get Flutter dependencies
flutter pub get
```

### 2. Firebase Setup (2 minutes)

```bash
# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Firebase (follow the prompts)
flutterfire configure
```

Select:
- Your Firebase project
- Platforms (Android, iOS, or both)

### 3. Run the App (1 minute)

```bash
# Start on connected device or emulator
flutter run

# Or with hot reload
flutter run -v
```

## What You Get

✅ User authentication (login/register)
✅ Birthday CRUD operations
✅ Calendar view
✅ Push notifications
✅ Dark mode support
✅ Material 3 design

## First Steps in the App

1. **Register**: Create an account with email and password
2. **Add Birthday**: Click + to add a birthday
3. **View Calendar**: See birthdays on calendar
4. **Set Reminders**: Choose reminder days
5. **Explore Settings**: Toggle dark mode, notifications

## Project Structure at a Glance

```
lib/
├── main.dart              # App entry point
├── src/
│   ├── core/             # Shared resources
│   ├── data/             # Services & repositories
│   ├── features/         # Feature modules
│   └── config/           # Configuration
```

## Common Commands

```bash
# Clean build
flutter clean
flutter pub get
flutter run

# Run tests
flutter test

# Analyze code
flutter analyze

# Build for production
flutter build apk --release
flutter build ios --release

# Format code
dart format lib/
```

## Troubleshooting Quick Fixes

### "Firebase not initializing"
```bash
flutter clean
rm pubspec.lock
flutter pub get
flutter run
```

### "Device not found"
```bash
flutter devices
# Check if emulator is running
flutter run -d <device-id>
```

### "Build fails on iOS"
```bash
cd ios
pod deintegrate
pod install
cd ..
flutter run
```

### "Firestore connection error"
- Check internet connection
- Verify Firebase credentials in `firebase_options.dart`
- Check Firestore database is active in Firebase Console

## Next Steps

1. **Explore the Code**: Look at `lib/src/features/authentication/` for reference
2. **Read Documentation**: See [Architecture](ARCHITECTURE.md) for detailed info
3. **Configure Firebase**: Follow [Firebase Setup Guide](FIREBASE_SETUP.md)
4. **Add Features**: Create new features in `lib/src/features/`
5. **Deploy**: Build and submit to stores

## Key Files to Know

| File | Purpose |
|------|---------|
| `main.dart` | App initialization |
| `src/core/theme/app_theme.dart` | Design system |
| `src/config/app_config.dart` | App configuration |
| `src/routes/app_router.dart` | Navigation setup |
| `src/data/repositories/` | Data operations |
| `firestore.rules` | Security rules |
| `functions/index.js` | Cloud functions |

## Testing Your Setup

```bash
# Quick test - should show no errors
flutter analyze

# Run unit tests
flutter test

# Check connected devices
flutter devices
```

## Developer Tips

### Hot Reload
- Press `r` in terminal during `flutter run` for instant code changes
- Press `R` to hot restart

### Debugging
```dart
print('Debug: $variable');  // Simple logging
debugPrint('Debug: $variable');  // Better for large strings
```

### State Management (Riverpod)
```dart
// Watch a provider
final birthdays = ref.watch(birthdaysProvider(userId));

// Modify state
ref.read(authProvider.notifier).logout();
```

### Firestore Testing
- Use Firestore emulator for testing
- Never test with production data
- Always use test accounts

## Architecture Quick Overview

```
User Action → Screen (Widget)
           ↓
       Provider (State)
           ↓
    Repository (Data Layer)
           ↓
    Service (Firebase)
           ↓
    Firestore/Storage/Auth
```

## Performance Tips

1. Use `const` constructors
2. Avoid rebuilds with `select()`
3. Lazy load images with `cached_network_image`
4. Use FutureProvider for async operations
5. Profile with DevTools

## Important Paths

- **Screens**: `lib/src/features/*/screens/`
- **Widgets**: `lib/src/features/*/widgets/`
- **Providers**: `lib/src/features/*/providers/`
- **Services**: `lib/src/data/services/`
- **Models**: `lib/src/data/models/`

## Getting Help

1. **Check Documentation**: README.md, ARCHITECTURE.md
2. **Search Issues**: GitHub issues for solutions
3. **Read Code Comments**: Understand existing patterns
4. **Review Examples**: Look at similar screens
5. **Ask Questions**: Create GitHub discussions

## Video Tutorials Setup

```bash
# Terminal 1: Run the app
flutter run

# Terminal 2: Open DevTools
flutter pub global run devtools

# Terminal 3: Check logs
flutter logs
```

## Next Development Steps

### If you want to:

**Add a new screen**:
1. Create `lib/src/features/feature_name/screens/screen_name.dart`
2. Create corresponding widgets in `widgets/`
3. Add provider in `providers/`
4. Register route in `src/routes/app_router.dart`

**Add a new feature**:
1. Create directory `lib/src/features/feature_name/`
2. Add screens, widgets, providers subdirectories
3. Create repository if needed
4. Add to main navigation

**Debug Firestore**:
1. Open Firebase Console
2. Navigate to Firestore Database
3. Check Collections and Documents
4. Use Rules Simulator for testing

**Test Notifications**:
1. Go to Firebase Console
2. Cloud Messaging → Send test message
3. Add device FCM token
4. Send and observe

## Production Checklist

Before deploying:
- [ ] Firebase rules are secure
- [ ] All tests pass
- [ ] No console errors
- [ ] App icons configured
- [ ] Splash screen added
- [ ] Billing enabled (Firebase)
- [ ] Error tracking setup
- [ ] Analytics enabled (optional)

## Useful Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Firebase Docs](https://firebase.google.com/docs)
- [Riverpod Guide](https://riverpod.dev)
- [Material 3 Design](https://m3.material.io)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)

---

**You're all set!** 🚀 Start building amazing features!

Any issues? Check the [README.md](README.md) for detailed documentation.
