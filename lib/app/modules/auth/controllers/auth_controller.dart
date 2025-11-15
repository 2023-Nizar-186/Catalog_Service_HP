// lib/app/modules/auth/controllers/auth_controller.dart

import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../data/providers/supabase_provider.dart';

class AuthController extends GetxController {
  final SupabaseProvider _supabase = SupabaseProvider();
  final Rxn<User> currentUser = Rxn<User>(null); 

  @override
  void onInit() {
    super.onInit();
    _supabase.client.auth.onAuthStateChange.listen((data) {
      currentUser.value = data.session?.user;
      if (currentUser.value != null) {
        Get.offAllNamed('/home');
      } else {
        Get.offAllNamed('/login'); 
      }
    });
  }

  Future<void> handleLogin(String email, String password) async {
    try {
      await _supabase.signIn(email, password);
    } on AuthException catch (e) {
      Get.snackbar('Error Login', e.message);
    }
  }
}