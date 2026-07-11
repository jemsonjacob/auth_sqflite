import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sql_authapp/model/usermodel.dart';
import 'package:sql_authapp/repositories/auth_repository.dart';

class AuthController extends ChangeNotifier {
  final AuthRepository _repository;

  AuthController({required this._repository});

  UserModel? _currentUser;
  bool _isLoggedIn = false;
  bool _isLoading = false;
  String? _errorMessage;
  String? _successMessage;

  // Getters
  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _isLoggedIn;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get successMessage => _successMessage;

  /// Clears success/error messages
  void clearMessages() {
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();
  }

  /// Register User
  Future<bool> register({
    required String username,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    clearMessages();

    _isLoading = true;
    notifyListeners();

    try {
      // Validate passwords
      if (password != confirmPassword) {
        _errorMessage = "Passwords do not match";
        _isLoading = false;
        notifyListeners();
        return false;
      }

      final newUser = UserModel(
        username: username.trim(),
        email: email.trim(),
        password: password,
      );

      final success = await _repository.register(newUser);

      if (success) {
        _successMessage = "Registration successful!";
      } else {
        _errorMessage = "Email already exists.";
      }

      _isLoading = false;
      notifyListeners();

      return success;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Login User
  Future<bool> login({required String email, required String password}) async {
    clearMessages();
    _isLoading = true;
    notifyListeners();

    try {
      final user = await _repository.login(email.trim(), password);

      if (user == null) {
        _errorMessage = "Invalid email or password.";
        _isLoading = false;
        notifyListeners();
        return false;
      }

      _currentUser = user;
      _isLoggedIn = true;
      await _saveLoginState(user.email);
      _successMessage = "Login successful.";

      _isLoading = false;
      notifyListeners();

      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Logout
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove('is_logged_in');
    await prefs.remove('last_user_email');

    _currentUser = null;
    _isLoggedIn = false;

    clearMessages();
  }

  Future<void> _saveLoginState(String email) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool('is_logged_in', true);
    await prefs.setString('last_user_email', email);
  }

  Future<void> loadLoginState() async {
    final prefs = await SharedPreferences.getInstance();

    final isLoggedIn = prefs.getBool('is_logged_in') ?? false;
    final email = prefs.getString('last_user_email');

    if (isLoggedIn && email != null) {
      final user = await _repository.getUserByEmail(email);

      if (user != null) {
        _currentUser = user;
        _isLoggedIn = true;
      }
    }

    notifyListeners();
  }

  Future<String?> getLastLoggedInUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString('last_user_email');
    } catch (e) {
      return null;
    }
  }
}
