import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  String _currentLanguage = 'en'; // اللغة الافتراضية إنجليزية

  ThemeMode get themeMode => _themeMode;
  String get currentLanguage => _currentLanguage;

  bool get isDarkMode {
    if (_themeMode == ThemeMode.system) {
      return WidgetsBinding.instance.platformDispatcher.platformBrightness == Brightness.dark;
    }
    return _themeMode == ThemeMode.dark;
  }

  void changeTheme(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners();
  }

  void changeLanguage(String langCode) {
    if (_currentLanguage == langCode) return;
    _currentLanguage = langCode;
    notifyListeners();
  }
}
