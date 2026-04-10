import 'package:flutter/foundation.dart';

// Simple local authentication service without Firebase
class SimpleAuthService {
  // Simulated user storage (in real app, use shared_preferences or local database)
  static final Map<String, Map<String, String>> _users = {};
  static Map<String, String>? _currentUser;

  // Get current user
  Map<String, String>? get currentUser => _currentUser;

  // Check if user is logged in
  bool get isLoggedIn => _currentUser != null;

  // Sign up with email and password
  Future<Map<String, String>?> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));

    // Check if user already exists
    if (_users.containsKey(email)) {
      throw 'An account with this email already exists.';
    }

    // Validate email
    if (!email.contains('@')) {
      throw 'Please enter a valid email address.';
    }

    // Validate password
    if (password.length < 6) {
      throw 'Password must be at least 6 characters long.';
    }

    // Create user
    final user = {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'email': email,
      'name': name,
    };

    _users[email] = {
      ...user,
      'password': password, // In real app, hash the password!
    };

    _currentUser = user;
    debugPrint('User signed up: $email');
    return user;
  }

  // Sign in with email and password
  Future<Map<String, String>?> signIn({
    required String email,
    required String password,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));

    // Check if user exists
    if (!_users.containsKey(email)) {
      throw 'No account found with this email.';
    }

    // Check password
    if (_users[email]!['password'] != password) {
      throw 'Incorrect password.';
    }

    // Sign in successful
    _currentUser = {
      'id': _users[email]!['id']!,
      'email': email,
      'name': _users[email]!['name']!,
    };

    debugPrint('User signed in: $email');
    return _currentUser;
  }

  // Sign out
  Future<void> signOut() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _currentUser = null;
    debugPrint('User signed out');
  }

  // Get user by email
  Map<String, String>? getUserByEmail(String email) {
    if (_users.containsKey(email)) {
      return {
        'id': _users[email]!['id']!,
        'email': email,
        'name': _users[email]!['name']!,
      };
    }
    return null;
  }
}
