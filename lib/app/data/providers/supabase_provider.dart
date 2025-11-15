// lib/app/data/providers/supabase_provider.dart (Supabase)

import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseProvider {
  final SupabaseClient client = Supabase.instance.client;

  Future<AuthResponse> signIn(String email, String password) async {
    return client.auth.signInWithPassword(email: email, password: password);
  }
  Future<void> signUp(String email, String password) async {
    await client.auth.signUp(email: email, password: password);
  }
  Future<void> saveUserData(String userId, String email) async {
    await client
        .from('user_profiles')
        .upsert({'id': userId, 'email': email});
  }
}