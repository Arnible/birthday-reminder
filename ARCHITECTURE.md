# Architecture Documentation

## Overview

Birthday Reminder follows **Clean Architecture** principles with a feature-based folder structure. This ensures scalability, maintainability, and testability.

## Architecture Layers

```
┌─────────────────────────────────────┐
│    Presentation Layer (UI)          │
│  (Screens, Widgets, Providers)      │
├─────────────────────────────────────┤
│    Domain Layer (Business Logic)    │
│  (Entities, Use Cases)              │
├─────────────────────────────────────┤
│    Data Layer (Data Management)     │
│  (Models, Repositories, Services)   │
├─────────────────────────────────────┤
│    External Services & APIs         │
│  (Firebase, REST APIs)              │
└─────────────────────────────────────┘
```

## Directory Structure

### Core Directory

Contains shared resources used across the entire app:

```
core/
├── theme/
│   └── app_theme.dart          # Material 3 theme definitions
├── constants/
│   └── app_constants.dart      # App-wide constants
└── utils/
    ├── validators.dart         # Input validation
    ├── date_utils.dart        # Date manipulation utilities
    └── extensions.dart        # Dart extension methods
```

### Config Directory

Application configuration and initialization:

```
config/
├── app_config.dart            # App initialization, notifications setup
├── firebase_options.dart      # Firebase configuration
└── routes/
    └── app_router.dart        # Navigation routing (Go Router)
```

### Data Layer

Handles all data operations:

```
data/
├── models/
│   ├── birthday_entity.dart   # Birthday domain entity + data model
│   └── user_entity.dart       # User domain entity + data model
│
├── repositories/
│   ├── birthday_repository.dart  # Birthday data operations
│   └── user_repository.dart      # User data operations
│
└── services/
    ├── authentication_service.dart  # Firebase Auth wrapper
    ├── firestore_service.dart      # Firestore operations
    └── storage_service.dart        # Firebase Storage wrapper
```

### Features Directory

Feature-based modular structure:

```
features/
├── authentication/
│   ├── providers/
│   │   └── auth_provider.dart      # Authentication state
│   ├── screens/
│   │   ├── login_screen.dart
│   │   ├── register_screen.dart
│   │   └── forgot_password_screen.dart
│   └── widgets/
│       ├── email_input.dart
│       ├── password_input.dart
│       └── auth_button.dart
│
├── dashboard/
│   ├── providers/
│   │   └── dashboard_provider.dart
│   ├── screens/
│   │   └── dashboard_screen.dart
│   └── widgets/
│       ├── birthday_card.dart
│       ├── stats_card.dart
│       └── upcoming_list.dart
│
├── birthdays/
│   ├── providers/
│   │   ├── birthday_provider.dart
│   │   └── birthday_list_provider.dart
│   ├── screens/
│   │   ├── birthdays_screen.dart
│   │   ├── add_birthday_screen.dart
│   │   ├── edit_birthday_screen.dart
│   │   └── birthday_detail_screen.dart
│   └── widgets/
│       ├── birthday_form.dart
│       ├── birthday_list_item.dart
│       └── relationship_selector.dart
│
├── calendar/
│   ├── providers/
│   │   └── calendar_provider.dart
│   ├── screens/
│   │   └── calendar_screen.dart
│   └── widgets/
│       ├── calendar_view.dart
│       ├── birthday_indicator.dart
│       └── date_picker.dart
│
├── profile/
│   ├── providers/
│   │   └── profile_provider.dart
│   ├── screens/
│   │   └── profile_screen.dart
│   └── widgets/
│       ├── profile_header.dart
│       ├── profile_form.dart
│       └── photo_picker.dart
│
└── settings/
    ├── providers/
    │   └── settings_provider.dart
    ├── screens/
    │   └── settings_screen.dart
    └── widgets/
        ├── notification_settings.dart
        ├── theme_toggle.dart
        └── language_selector.dart
```

## Design Patterns

### 1. Repository Pattern

Separates data sources from business logic:

```dart
// Interface (implicit in Dart)
class BirthdayRepository {
  Future<List<Birthday>> getAllBirthdays(String userId) async { }
  Future<String> addBirthday({ ... }) async { }
  Future<void> updateBirthday({ ... }) async { }
}

// Usage in Provider
final birthdaysProvider = FutureProvider.family((ref, userId) async {
  final repo = ref.watch(birthdayRepositoryProvider);
  return repo.getAllBirthdays(userId);
});
```

### 2. Dependency Injection (Riverpod)

Manages dependencies and provides instances:

```dart
final authServiceProvider = Provider<AuthenticationService>((ref) {
  final firebaseAuth = ref.watch(firebaseAuthProvider);
  return AuthenticationService(firebaseAuth);
});

final userRepositoryProvider = Provider<UserRepository>((ref) {
  final firestore = ref.watch(firestoreServiceProvider);
  return UserRepository(firestore);
});
```

### 3. Provider Pattern (State Management)

Riverpod providers for reactive state management:

```dart
// Immutable state provider
final isAuthenticatedProvider = Provider<bool>((ref) {
  return ref.watch(authProvider).maybeWhen(
    data: (user) => user != null,
    orElse: () => false,
  );
});

// Async state provider
final birthdaysProvider = FutureProvider.family<List<Birthday>, String>((ref, userId) async {
  final repo = ref.watch(birthdayRepositoryProvider);
  return repo.getAllBirthdays(userId);
});

// State notifier for mutable state
final authProvider = StateNotifierProvider<AuthNotifier, AsyncValue<User?>>((ref) {
  final service = ref.watch(authenticationServiceProvider);
  return AuthNotifier(service);
});
```

### 4. Builder Pattern

For complex widgets:

```dart
class BirthdayForm extends StatelessWidget {
  final Birthday? birthday;
  final Function(Birthday) onSave;

  const BirthdayForm({
    this.birthday,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      child: ListView(
        children: [
          // Form fields
        ],
      ),
    );
  }
}
```

### 5. Singleton Pattern

Services are singletons via Provider:

```dart
final authServiceProvider = Provider<AuthenticationService>((ref) {
  // Only created once, reused everywhere
  return AuthenticationService(FirebaseAuth.instance);
});
```

## Data Flow

### Authentication Flow

```
LoginScreen
    ↓
AuthNotifier.login()
    ↓
AuthenticationService.loginWithEmailPassword()
    ↓
FirebaseAuth.signInWithEmailAndPassword()
    ↓
AuthNotifier updates state
    ↓
UI rebuilds with authenticated user
```

### Birthday Management Flow

```
AddBirthdayScreen
    ↓
BirthdayRepository.addBirthday()
    ↓
FirestoreService.addBirthday()
    ↓
Firestore stores document
    ↓
birthdaysProvider updates (if listening)
    ↓
BirthdaysScreen rebuilds with new data
```

## State Management Strategy

### Riverpod Providers Used

1. **Sync Providers**: For computed values
   ```dart
   final isAuthenticatedProvider = Provider<bool>((ref) { ... });
   ```

2. **Async Providers**: For data fetching
   ```dart
   final birthdaysProvider = FutureProvider.family<List<Birthday>, String>((ref, userId) async { ... });
   ```

3. **Stream Providers**: For real-time data
   ```dart
   final birthdaysStreamProvider = StreamProvider.family<List<Birthday>, String>((ref, userId) { ... });
   ```

4. **State Notifiers**: For complex state
   ```dart
   final authProvider = StateNotifierProvider<AuthNotifier, AsyncValue<User?>>((ref) { ... });
   ```

## Error Handling

### Service Level
```dart
Future<void> addBirthday({...}) async {
  try {
    // Operation
  } on FirebaseAuthException catch (e) {
    throw _handleAuthException(e);
  }
}
```

### Repository Level
```dart
Future<String> addBirthday({...}) async {
  try {
    return await _firestoreService.addBirthday(...);
  } catch (e) {
    throw _handleException(e);
  }
}
```

### UI Level
```dart
Consumer(
  builder: (context, ref, child) {
    final birthdaysAsync = ref.watch(birthdaysProvider(userId));
    
    return birthdaysAsync.when(
      data: (birthdays) => BirthdaysList(birthdays),
      loading: () => LoadingWidget(),
      error: (error, stack) => ErrorWidget(error: error),
    );
  },
)
```

## Testing Strategy

### Unit Tests
```dart
test('Birthday age calculation', () {
  final birthday = Birthday(
    dateOfBirth: DateTime(2000, 5, 15),
    // ...
  );
  expect(birthday.ageYears, 24);
});
```

### Provider Tests
```dart
test('Auth provider initializes correctly', (WidgetTester tester) async {
  final container = ProviderContainer();
  final auth = container.read(authProvider);
  expect(auth, isA<AsyncValue<User?>>());
});
```

### Widget Tests
```dart
testWidgets('BirthdayCard displays correctly', (WidgetTester tester) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: BirthdayCard(birthday: testBirthday),
      ),
    ),
  );
  expect(find.text('Test Name'), findsOneWidget);
});
```

## Best Practices

1. **Keep layers separate**: Don't import from UI in data layer
2. **Use immutable models**: Helps with state management
3. **Name providers clearly**: Use `provider` suffix
4. **Handle errors gracefully**: Always catch exceptions
5. **Test edge cases**: Empty lists, null values, errors
6. **Use constants**: Define magic strings as constants
7. **Comment complex logic**: Help future maintainers
8. **Keep widgets focused**: Single responsibility
9. **Use extensions**: DRY principle for common operations
10. **Monitor performance**: Use Riverpod DevTools

## Performance Considerations

1. **Lazy Loading**: Providers compute only when watched
2. **Caching**: Riverpod caches provider results
3. **Memoization**: Use `select()` to prevent unnecessary rebuilds
4. **Async Handling**: Use Future/Stream providers efficiently
5. **Image Caching**: Use `cached_network_image` for photos

## Security Considerations

1. **Never expose API keys**: Use environment variables
2. **Validate all inputs**: Use validators.dart
3. **Firestore rules**: Enforce access control
4. **Storage rules**: Restrict file access
5. **Data encryption**: At transit (HTTPS) and rest (Firestore)
6. **User isolation**: Each user accesses only their data

## Scalability

This architecture supports:
- Adding new features easily
- Switching services (Firebase → custom backend)
- Testing each layer independently
- Parallel development
- Large team collaboration
- Performance optimization at each layer

---

For more details on specific components, see individual module documentation.
