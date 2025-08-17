import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepository {
  static const _kTokenKey = 'auth_token';
  Future<bool> hasToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_kTokenKey);
    }

  Future<void> persistToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kTokenKey, token);
  }

  Future<void> deleteToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kTokenKey);
  }

  Future<String> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 700)); // simulate API
    if (email.isNotEmpty && password.length >= 4) {
      return 'fake_jwt_token_${DateTime.now().millisecondsSinceEpoch}';
    }
    throw Exception('Invalid credentials');
  }
}
