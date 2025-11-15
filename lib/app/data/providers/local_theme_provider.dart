// lib/app/data/providers/local_theme_provider.dart (SharedPreferences)

import 'package:shared_preferences/shared_preferences.dart';

class LocalThemeProvider {
  static late SharedPreferences _prefs; 
  static const String _themeKey = 'isDarkMode';

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }
  bool getThemeMode() => _prefs.getBool(_themeKey) ?? false;
  Future<void> saveThemeMode(bool isDarkMode) async => await _prefs.setBool(_themeKey, isDarkMode);
}