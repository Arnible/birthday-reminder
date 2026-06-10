# Changelog

All notable changes to the Birthday Reminder project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2024-01-15

### Added
- Initial release of Birthday Reminder
- User authentication with Firebase (email/password, password reset)
- Birthday management (Create, Read, Update, Delete, Archive)
- Birthday search and filter functionality
- Calendar view with birthday indicators
- Customizable birthday reminders (0, 1, 3, 7 days before)
- Local and push notifications via Firebase Cloud Messaging
- User profile management with photo upload
- Settings screen (dark mode, notifications, language placeholder)
- Cloud Firestore database integration
- Firebase Storage for user and birthday photos
- Cloud Functions for daily birthday reminder checks
- Material 3 design with light and dark modes
- Responsive UI for phones and tablets
- Bottom navigation bar with 5 main sections
- Relationship categorization (Family, Friend, Church Member, Classmate, Workmate, Other)
- Birthday statistics (upcoming, this week, this month)
- Firestore security rules for data privacy
- Comprehensive error handling and validation
- Offline-first local state management
- Provider/Riverpod state management
- Unit tests for core functionality

### Features Included
- **Authentication Module**
  - User registration and login
  - Password reset functionality
  - Email verification
  - Account deletion
  - Profile updates

- **Birthday Management**
  - Add birthdays with detailed information
  - Edit existing birthdays
  - Delete or archive birthdays
  - Rich birthday details (name, email, phone, DOB, relationship, notes, photo)
  - Age calculation
  - Days until birthday calculation

- **Dashboard**
  - Overview of upcoming birthdays
  - Quick statistics
  - Birthdays this week/month
  - Upcoming birthday cards

- **Calendar**
  - Monthly calendar view
  - Birthday indicators on calendar
  - Tap to view birthdays for specific date
  - Month navigation

- **Search & Filter**
  - Search by name
  - Filter by relationship
  - Filter by birthday status

- **Settings**
  - Dark mode toggle
  - Notification preferences
  - Reminder customization
  - Language placeholder for future localization

- **Notifications**
  - Local notifications
  - Firebase Cloud Messaging integration
  - Scheduled reminders
  - Notification customization

- **Profile**
  - User profile information
  - Profile picture upload
  - Email update
  - Password change
  - Logout functionality

### Technical Implementation
- Flutter 3.x with Dart 3.x
- Clean Architecture with feature-based structure
- Repository Pattern for data management
- Dependency Injection with Riverpod
- Firebase services (Auth, Firestore, Storage, FCM, Functions)
- Material 3 design tokens
- Google Fonts integration
- Table Calendar package for calendar UI
- Local notifications with Flutter Local Notifications
- Comprehensive error handling
- Input validation

### Backend Services
- Firebase Authentication
- Cloud Firestore with subcollections
- Firebase Storage for media
- Firebase Cloud Messaging (FCM)
- Firebase Cloud Functions for automation
- Firestore security rules for data protection

### Documentation
- Comprehensive README with setup instructions
- Firebase configuration guide
- Build and deployment instructions
- Architecture documentation
- Contributing guidelines
- Code examples and best practices

## [Future Versions]

### Planned for v1.1.0
- [ ] Export birthdays to CSV
- [ ] Import birthdays from contacts
- [ ] Birthday statistics and insights dashboard
- [ ] Multiple calendar views (week, agenda)
- [ ] Wish templates and suggestions
- [ ] Social media integration for wishes
- [ ] Localization (multiple languages)

### Planned for v1.2.0
- [ ] Organization/team mode
- [ ] Shared birthday lists
- [ ] Multi-user support
- [ ] Admin dashboard
- [ ] Advanced analytics

### Planned for v2.0.0
- [ ] SMS birthday reminders
- [ ] Email notifications
- [ ] WhatsApp integration
- [ ] Backend API improvements
- [ ] Enhanced security features
- [ ] Premium features

---

## How to Read This Changelog

- **Added**: New features
- **Changed**: Changes in existing functionality
- **Deprecated**: Soon-to-be removed features
- **Removed**: Removed features
- **Fixed**: Bug fixes
- **Security**: Vulnerability fixes or security improvements

## Version History

### Version Naming Convention
- MAJOR.MINOR.PATCH
- MAJOR: Breaking changes
- MINOR: New features, backwards compatible
- PATCH: Bug fixes, backwards compatible

---

For more information about versioning, see [Semantic Versioning](https://semver.org/).

For contribution guidelines, see [CONTRIBUTING.md](CONTRIBUTING.md).
