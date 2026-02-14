import 'package:flutter/material.dart';

class ThemeProvider with ChangeNotifier {
  // الحالة الافتراضية هي الوضع الداكن
  bool _isDarkMode = true;
  bool get isDarkMode => _isDarkMode;

  // دالة تبديل الثيم
  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners(); // تنبيه التطبيق بالكامل ليقوم بتحديث الألوان
  }
}