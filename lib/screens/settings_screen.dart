import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("الإعدادات", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 20),
              _buildProfileHeader(context),
              const SizedBox(height: 30),

              // قسم إدارة البيانات
              _buildSectionTitle("إدارة البيانات"),
              _buildSettingItem(
                context,
                Icons.storage_rounded,
                "ربط قاعدة بيانات MySQL",
                "إعدادات السيرفر والاتصال",
                Colors.blueAccent,
                    () => _showComingSoon(context, "إعدادات MySQL"),
              ),
              _buildSettingItem(
                context,
                Icons.sync_rounded,
                "مزامنة البيانات الآن",
                "تحديث المخزون من السيرفر",
                AppColors.primary,
                    () => _showSyncDialog(context),
              ),

              const SizedBox(height: 20),

              // قسم تفضيلات التطبيق
              _buildSectionTitle("تفضيلات التطبيق"),
              _buildSettingItem(
                context,
                Icons.language_rounded,
                "لغة التطبيق",
                "اللغة العربية",
                Colors.orangeAccent,
                    () => _showLanguagePicker(context),
              ),

              _buildSettingItem(
                context,
                Icons.notifications_active_outlined,
                "تنبيهات النظام",
                "مفعلة",
                Colors.greenAccent,
                    () {}, // يمكن ربطها بـ Switch لاحقاً
              ),

              const SizedBox(height: 40),
              _buildLogoutButton(context),
            ],
          ),
        ),
      ),
    );
  }

  // دالة لإظهار رسالة "قريباً"
  void _showComingSoon(BuildContext context, String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("ميزة $title ستكون متاحة عند ربط الـ API")),
    );
  }

  // نافذة مزامنة تجريبية
  void _showSyncDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.fieldFill,
        title: const Text("مزامنة البيانات", style: TextStyle(color: Colors.white)),
        content: const Text(
          "هل تريد تحديث قائمة المنتجات من قاعدة بيانات MySQL؟",
          style: TextStyle(color: AppColors.textGrey),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("إلغاء")),
          TextButton(onPressed: () => Navigator.pop(context),
              child: const Text("تحديث", style: TextStyle(color: AppColors.primary))),
        ],
      ),
    );
  }

  // نافذة اختيار اللغة
  void _showLanguagePicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.fieldFill,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text("العربية", style: TextStyle(color: Colors.white)),
              trailing: const Icon(Icons.check, color: AppColors.primary),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              title: const Text("English", style: TextStyle(color: Colors.white)),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }

  // عنصر إعداد فردي
  Widget _buildSettingItem(BuildContext context, IconData icon, String title,
      String subtitle, Color iconColor, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(color: AppColors.fieldFill, borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: Icon(icon, color: iconColor),
        title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 15)),
        subtitle: Text(subtitle, style: const TextStyle(color: AppColors.textGrey, fontSize: 11)),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, color: AppColors.textGrey, size: 14),
        onTap: onTap,
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: AppColors.fieldFill, borderRadius: BorderRadius.circular(25)),
      child: const Row(
        children: [
          CircleAvatar(radius: 30, backgroundColor: AppColors.primary,
              child: Icon(Icons.person, color: Colors.black)),
          SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("أدمن المتجر",
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              Text("admin@techstore.com",
                  style: TextStyle(color: AppColors.textGrey, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Align(
        alignment: Alignment.centerRight,
        child: Text(title,
            style: const TextStyle(color: AppColors.textGrey,
                fontSize: 12, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: TextButton.icon(
        onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
        icon: const Icon(Icons.logout, color: Colors.redAccent),
        label: const Text("تسجيل الخروج",
            style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
        style: TextButton.styleFrom(
          backgroundColor: Colors.redAccent.withOpacity(0.05),
          padding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }
}