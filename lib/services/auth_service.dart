import 'package:supabase_flutter/supabase_flutter.dart';
import 'supabase_config.dart';

class AuthService {
  final SupabaseClient _supabase = Supabase.instance.client;

  // Get current user
  User? get currentUser => _supabase.auth.currentUser;

  // Sign up user
  Future<AuthResponse> signUpUser(String email, String password) async {
    final response = await _supabase.auth.signUp(
      email: email,
      password: password,
    );
    
    if (response.user != null) {
      // Create user profile with role 'user'
      await _supabase.from('user_profiles').insert({
        'id': response.user!.id,
        'role': 'user',
        'name': null,
        'phone': null,
      });
    }
    
    return response;
  }

  // Sign up admin
  Future<AuthResponse> signUpAdmin(String email, String password) async {
    final response = await _supabase.auth.signUp(
      email: email,
      password: password,
    );
    
    if (response.user != null) {
      // Create user profile with role 'admin'
      await _supabase.from('user_profiles').insert({
        'id': response.user!.id,
        'role': 'admin',
        'name': null,
        'phone': null,
      });
    }
    
    return response;
  }

  // Sign in
  Future<AuthResponse> signIn(String email, String password) async {
    return await _supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  // Sign out
  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }

  // Get user role
  Future<String?> getUserRole() async {
    final user = currentUser;
    if (user == null) return null;

    final response = await _supabase
        .from('user_profiles')
        .select('role')
        .eq('id', user.id)
        .single();

    return response['role'] as String?;
  }

  // Get user profile
  Future<Map<String, dynamic>?> getUserProfile() async {
    final user = currentUser;
    if (user == null) return null;

    final response = await _supabase
        .from('user_profiles')
        .select()
        .eq('id', user.id)
        .single();

    return response;
  }

  // Update user profile
  Future<void> updateUserProfile({String? name, String? phone}) async {
    final user = currentUser;
    if (user == null) throw Exception('No user logged in');

    await _supabase.from('user_profiles').update({
      if (name != null) 'name': name,
      if (phone != null) 'phone': phone,
    }).eq('id', user.id);
  }
}
