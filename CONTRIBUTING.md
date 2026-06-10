# Contributing to Birthday Reminder

Thank you for your interest in contributing! We appreciate your help in making Birthday Reminder better.

## Code of Conduct

By participating in this project, you agree to maintain a respectful and inclusive environment for all contributors.

## Getting Started

1. **Fork the repository**
   ```bash
   git clone https://github.com/yourusername/birthday_reminder.git
   cd birthday_reminder
   ```

2. **Create a feature branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

3. **Install dependencies**
   ```bash
   flutter pub get
   ```

4. **Make your changes**
   - Follow the project's code style
   - Write clear commit messages
   - Update documentation as needed

5. **Test your changes**
   ```bash
   flutter test
   flutter analyze
   ```

6. **Push and create a pull request**
   ```bash
   git push origin feature/your-feature-name
   ```

## Development Guidelines

### Code Style

- Follow [Dart Style Guide](https://dart.dev/guides/language/effective-dart/style)
- Use meaningful variable and function names
- Keep functions focused and single-responsibility
- Comment complex logic

### Commit Messages

- Use clear and descriptive messages
- Start with a verb (Add, Fix, Update, Remove, etc.)
- Keep the first line under 50 characters
- Provide more detail in subsequent paragraphs if needed

Examples:
```
Add birthday search functionality
Fix date validation for leap year
Update authentication UI design
Remove deprecated notification method
```

### Pull Request Process

1. Update the README.md with any new features
2. Add/update tests for your changes
3. Ensure all tests pass
4. Keep your PR focused on a single feature or fix
5. Provide a clear description of what you've changed

### File Organization

- Models: `/lib/src/data/models/`
- Services: `/lib/src/data/services/`
- Repositories: `/lib/src/data/repositories/`
- Screens: `/lib/src/features/*/screens/`
- Widgets: `/lib/src/features/*/widgets/`
- Providers: `/lib/src/features/*/providers/`

### Testing

Write tests for:
- New models and entities
- Repository methods
- Provider logic
- Utility functions

Run tests with:
```bash
flutter test
```

### Documentation

- Add comments to complex code
- Update README for new features
- Document new endpoints or APIs
- Include examples where helpful

## Feature Development

### Adding a New Feature

1. Create a new feature directory under `lib/src/features/`
2. Organize into: `screens/`, `widgets/`, `providers/`
3. Create corresponding repositories if needed
4. Add to routing in `app_router.dart`
5. Update README with feature description

### Bug Fixes

- Create an issue describing the bug
- Reference the issue in your PR
- Include a test that reproduces the bug
- Verify the fix works

## Release Process

1. Update version in `pubspec.yaml`
2. Update `CHANGELOG.md`
3. Create a release tag: `v1.0.0`
4. Build for both Android and iOS

## Reporting Issues

When reporting bugs, please include:
- Clear description of the problem
- Steps to reproduce
- Expected behavior
- Actual behavior
- Flutter version and platform info
- Screenshots or logs if applicable

## Questions or Need Help?

- Check existing issues and PRs
- Review documentation in README
- Email: support@birthdayreminder.com

## Recognition

Contributors will be recognized in:
- Project README
- Release notes
- Contributors list

## License

By contributing, you agree that your contributions will be licensed under the MIT License.

---

Happy contributing! 🎉
