// lib/app/modules/settings/controllers/theme_controller.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/providers/local_theme_provider.dart';

class ThemeController extends GetxController {
  RxBool isDarkMode = false.obs;
  final LocalThemeProvider _provider = LocalThemeProvider();

  @override
  void onInit() {
    super.onInit();
    isDarkMode.value = _provider.getThemeMode(); 
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
  }

  void toggleTheme() async {
    isDarkMode.toggle(); 
    await _provider.saveThemeMode(isDarkMode.value); 
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
  }
}