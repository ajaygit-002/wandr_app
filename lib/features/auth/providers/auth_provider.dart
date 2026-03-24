import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/user.dart';
import '../../../services/mock_data.dart';

/// Authentication state.
enum AuthStatus { initial, authenticated, unauthenticated, loading }

class AuthState {
  final AuthStatus status;
  final AppUser? user;
  final String? error;

  const AuthState({
    this.status = AuthStatus.initial,
    this.user,
    this.error,
  });

  AuthState copyWith({AuthStatus? status, AppUser? user, String? error}) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      error: error,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState());

  /// Simulate login.
  Future<void> login(String email, String password) async {
    state = state.copyWith(status: AuthStatus.loading);
    await Future.delayed(const Duration(seconds: 1));

    if (email.isNotEmpty && password.length >= 6) {
      state = state.copyWith(
        status: AuthStatus.authenticated,
        user: MockData.currentUser.copyWith(email: email),
      );
    } else {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        error: 'Invalid email or password (min 6 chars)',
      );
    }
  }

  /// Simulate signup.
  Future<void> signup(String name, String email, String password) async {
    state = state.copyWith(status: AuthStatus.loading);
    await Future.delayed(const Duration(seconds: 1));

    if (name.isNotEmpty && email.isNotEmpty && password.length >= 6) {
      state = state.copyWith(
        status: AuthStatus.authenticated,
        user: MockData.currentUser.copyWith(name: name, email: email),
      );
    } else {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        error: 'Please fill all fields correctly',
      );
    }
  }

  /// Google Sign-In simulation.
  Future<void> signInWithGoogle() async {
    state = state.copyWith(status: AuthStatus.loading);
    await Future.delayed(const Duration(seconds: 1));
    state = state.copyWith(
      status: AuthStatus.authenticated,
      user: MockData.currentUser,
    );
  }

  /// Logout.
  void logout() {
    state = const AuthState(status: AuthStatus.unauthenticated);
  }

  /// Skip auth (for demo).
  void skipAuth() {
    state = AuthState(
      status: AuthStatus.authenticated,
      user: MockData.currentUser,
    );
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});
