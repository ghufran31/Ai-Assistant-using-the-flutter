import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/supabase_service.dart';

class AuthProvider extends ChangeNotifier {
  final SupabaseService _supabaseService = SupabaseService();
  UserModel? _user;
  bool _isLoading = false;
  String? _errorMessage;

  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isLoggedIn => _user != null;

  AuthProvider() {
    _loadUser();
  }

  void _loadUser() {
    _user = _supabaseService.getCurrentUser();
    notifyListeners();
  }

  Future<bool> login({required String email, required String password}) async {
    _setLoading(true);
    _clearError();

    if (email.isEmpty || password.isEmpty) {
      _setError('Email and password cannot be empty.');
      _setLoading(false);
      return false;
    }

    try {
      final user = await _supabaseService.login(email: email, password: password);
      _user = user;
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError(e.toString().replaceAll('Exception: ', '').replaceAll('AuthException(message: ', '').replaceAll(', statusCode: 400)', ''));
      _setLoading(false);
      return false;
    }
  }

  Future<bool> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    _setLoading(true);
    _clearError();

    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      _setError('All fields are required.');
      _setLoading(false);
      return false;
    }

    if (password.length < 6) {
      _setError('Password must be at least 6 characters.');
      _setLoading(false);
      return false;
    }

    if (!email.contains('@')) {
      _setError('Please enter a valid email address.');
      _setLoading(false);
      return false;
    }

    try {
      final user = await _supabaseService.signUp(name: name, email: email, password: password);
      await _supabaseService.logout(); // Force login
      _user = null;
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError(e.toString().replaceAll('Exception: ', '').replaceAll('AuthException(message: ', '').replaceAll(', statusCode: 400)', ''));
      _setLoading(false);
      return false;
    }
  }

  Future<void> logout() async {
    await _supabaseService.logout();
    _user = null;
    notifyListeners();
  }

  void _setLoading(bool val) {
    _isLoading = val;
    notifyListeners();
  }

  void _setError(String msg) {
    _errorMessage = msg;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
  }

  void clearError() => _clearError();
}
