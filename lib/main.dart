import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http; // يجب استخدام as http
import 'dart:convert';

import 'providers/theme_provider.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/main_layout.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const HardwareStoreApp(),
    ),
  );
}

class HardwareStoreApp extends StatelessWidget {
  const HardwareStoreApp({super.key});

  // دالة للتحقق من وجود مستخدم
  Future<String> checkUserStatus() async {
    try {
      // ملاحظة هامة: يجب تغيير 192.168.1.XX إلى الـ IP الخاص بجهازك
      // إذا كنتِ تستخدمين محاكي الأندرويد (Emulator)، استخدمي 10.0.2.2 بدلاً من الـ IP
      final response = await http.get(
        Uri.parse("http://192.168.1.XX/hardware_api/check_user.php"),
      );

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        return data['status'];
      } else {
        return "empty";
      }
    } catch (e) {
      print("Error fetching status: $e"); // لطباعة الخطأ في الـ Console
      return "empty";
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'متجر الإلكترونيات الذكي',
      themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: const Color(0xFF38BDF8),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
      ),
      home: FutureBuilder<String>(
        future: checkUserStatus(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          if (snapshot.data == "exists") {
            return const LoginScreen();
          } else {
            return const RegisterScreen();
          }
        },
      ),
    );
  }
}