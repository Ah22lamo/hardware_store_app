import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../screens/main_layout.dart'; // للعودة للرئيسية

class MainDrawer extends StatelessWidget {
  const MainDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: AppColors.background,
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Column(
            children: [
              // رأس القائمة مع بيانات المستخدم
              UserAccountsDrawerHeader(
                decoration: const BoxDecoration(color: AppColors.fieldFill),
                currentAccountPicture: const CircleAvatar(
                  backgroundColor: AppColors.primary,
                  child: Icon(Icons.person, size: 40, color: Colors.black),
                ),
                accountName: const Text(
                  "مدير المتجر",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                accountEmail: const Text(
                  "admin@techstore.com",
                  style: TextStyle(color: AppColors.textGrey),
                ),
              ),

              // خيارات التنقل
              _buildDrawerItem(
                icon: Icons.home_outlined,
                title: "الرئيسية",
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const MainLayout()),
                  );
                },
              ),
              _buildDrawerItem(
                icon: Icons.inventory_2_outlined,
                title: "إدارة المخزون",
                onTap: () => Navigator.pop(context),
              ),
              _buildDrawerItem(
                icon: Icons.bar_chart_outlined,
                title: "التقارير المالية",
                onTap: () {},
              ),

              const Divider(color: Colors.white10, indent: 20, endIndent: 20),

              _buildDrawerItem(
                icon: Icons.help_outline_rounded,
                title: "الدعم الفني",
                onTap: () {},
              ),
              _buildDrawerItem(
                icon: Icons.info_outline_rounded,
                title: "حول التطبيق",
                onTap: () {},
              ),

              const Spacer(), // دفع زر الخروج للأسفل
              _buildDrawerItem(
                icon: Icons.logout_rounded,
                title: "تسجيل الخروج",
                color: Colors.redAccent,
                onTap: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // دالة مساعدة لبناء العناصر بشكل موحد
  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color color = Colors.white,
  }) {
    return ListTile(
      leading: Icon(icon,
          color: color == Colors.white ? AppColors.primary : color),
      title: Text(
        title,
        style: TextStyle(color: color, fontWeight: FontWeight.w500),
      ),
      onTap: onTap,
    );
  }
}