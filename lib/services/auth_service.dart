import '../core/app_runtime.dart';

class AppUser {
  final String uid;
  final String email;

  const AppUser({
    required this.uid,
    required this.email,
  });
}

class AuthService {
  static const AppUser? _currentUser = null;

  static Future<AppUser?> login(String email, String password) async {
    if (AppRuntime.isGuestMode) return null;
    return _currentUser;
  }

  static Future<AppUser?> register(String email, String password) async {
    if (AppRuntime.isGuestMode) return null;
    return _currentUser;
  }

  static Future<void> logout() async {}

  static AppUser? get currentUser => _currentUser;

  static Stream<AppUser?> get authStateChanges => const Stream<AppUser?>.empty();
}
