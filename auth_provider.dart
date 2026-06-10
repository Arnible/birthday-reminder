import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb_auth;
import '../services/authentication_service.dart';

// Auth State Notifier
class AuthNotifier extends StateNotifier<AsyncValue<fb_auth.User?>> {
  final AuthenticationService _authService;

  AuthNotifier(this._authService) : super(const AsyncValue.loading()) {
    _init();
  }

  void _init() {
    state = AsyncValue.data(_authService.currentUser);
    _authService.authStateChanges.listen((user) {
      state = AsyncValue.data(user);
    });
  }

  Future<void> register({
    required String email,
    required String password,
    required String fullName,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final result = await _authService.registerWithEmailPassword(
        email: email,
        password: password,
      );
      return result.user;
    });
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final result = await _authService.loginWithEmailPassword(
        email: email,
        password: password,
      );
      return result.user;
    });
  }

  Future<void> logout() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _authService.signOut();
      return null;
    });
  }

  Future<void> resetPassword(String email) async {
    await _authService.sendPasswordResetEmail(email);
  }

  Future<void> updateProfile({
    required String displayName,
    String? photoURL,
  }) async {
    await _authService.updateUserProfile(
      displayName: displayName,
      photoURL: photoURL,
    );
  }

  Future<void> updateEmail(String newEmail) async {
    await _authService.updateEmail(newEmail);
  }

  Future<void> updatePassword(String newPassword) async {
    await _authService.updatePassword(newPassword);
  }

  Future<void> sendEmailVerification() async {
    await _authService.sendEmailVerification();
  }

  Future<void> deleteAccount() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _authService.deleteAccount();
      return null;
    });
  }
}

// Auth provider
final authProvider = StateNotifierProvider<AuthNotifier, AsyncValue<fb_auth.User?>>((ref) {
  final authService = ref.watch(authenticationServiceProvider);
  return AuthNotifier(authService);
});

// Auth state helper
final isAuthenticatedProvider = Provider<bool>((ref) {
  return ref.watch(authProvider).maybeWhen(
        data: (user) => user != null,
        orElse: () => false,
      );
});

// Get current user
final currentUserProvider = Provider<fb_auth.User?>((ref) {
  return ref.watch(authProvider).maybeWhen(
        data: (user) => user,
        orElse: () => null,
      );
});

// Get current user ID
final currentUserIdProvider = Provider<String?>((ref) {
  return ref.watch(currentUserProvider)?.uid;
});
