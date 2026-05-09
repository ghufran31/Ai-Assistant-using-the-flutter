import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user_model.dart';

class SupabaseService {
  final SupabaseClient _client = Supabase.instance.client;

  // Sign up a new user
  Future<UserModel> signUp({required String name, required String email, required String password}) async {
    final AuthResponse response = await _client.auth.signUp(
      email: email,
      password: password,
      data: {'full_name': name},
    );

    final User? user = response.user;
    if (user == null) {
      throw Exception('Signup failed: No user returned');
    }

    return UserModel(
      id: user.id,
      name: user.userMetadata?['full_name'] ?? email.split('@').first,
      email: user.email ?? email,
    );
  }

  // Log in an existing user
  Future<UserModel> login({required String email, required String password}) async {
    final AuthResponse response = await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );

    final User? user = response.user;
    if (user == null) {
      throw Exception('Login failed: Invalid credentials');
    }

    return UserModel(
      id: user.id,
      name: user.userMetadata?['full_name'] ?? email.split('@').first,
      email: user.email ?? email,
    );
  }

  // Log out the current user
  Future<void> logout() async {
    await _client.auth.signOut();
  }

  // Get current user if logged in
  UserModel? getCurrentUser() {
    final User? user = _client.auth.currentUser;
    if (user != null) {
      return UserModel(
        id: user.id,
        name: user.userMetadata?['full_name'] ?? user.email?.split('@').first ?? 'User',
        email: user.email ?? '',
      );
    }
    return null;
  }
}
