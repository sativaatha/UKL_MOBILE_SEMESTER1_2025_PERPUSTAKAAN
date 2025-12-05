import 'dart:async';

class AuthService {
  static bool _isLoggedIn = false; // Status awal

  bool get isLoggedIn => _isLoggedIn;

  Future<bool> login(String email, String password) async {
    // Simulasi otentikasi (Password: password, Email: user@example.com)
    await Future.delayed(const Duration(milliseconds: 500));
    if (email == 'user@example.com' && password == 'password') {
      _isLoggedIn = true;
      return true;
    }
    _isLoggedIn = false;
    return false;
  }

  void logout() {
    _isLoggedIn = false;
  }
}