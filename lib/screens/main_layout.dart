import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import 'products_screen.dart';
import 'debts_list_screen.dart';
import 'reminders_screen.dart';
import 'settings_screen.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;

  // قائمة الشاشات المرتبطة بالأزرار
  final List<Widget> _screens = [
    const ProductsScreen(),   // الفهرس 0
    const DebtsListScreen(),  // الفهرس 1
    const RemindersScreen(),  // الفهرس 2
    const SettingsScreen(),   // الفهرس 3
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: Directionality(
        textDirection: TextDirection.rtl,
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.fieldFill,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.textGrey,
          items: const [
            BottomNavigationBarItem(
                icon: Icon(Icons.inventory_2_outlined), label: "المنتجات"),
            BottomNavigationBarItem(
                icon: Icon(Icons.monetization_on_outlined), label: "الديون"),
            BottomNavigationBarItem(
                icon: Icon(Icons.notifications_active_outlined),
                label: "التذكيرات"),
            BottomNavigationBarItem(
                icon: Icon(Icons.settings_outlined), label: "الإعدادات"),
          ],
        ),
      ),
    );
  }
}