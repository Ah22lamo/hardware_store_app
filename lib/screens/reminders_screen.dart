import 'package:flutter/material.dart';
import '../core/app_colors.dart';

class RemindersScreen extends StatelessWidget {
  const RemindersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "التذكيرات القادمة",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              _buildNotificationToggle(), // خيار تفعيل الإشعارات
              const SizedBox(height: 25),
              const Text(
                "مواعيد السداد القريبة",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  children: [
                    _buildReminderItem(
                      "قسط iPhone 15 - محمد علي",
                      "متبقي يومان على السداد",
                      "12 مايو",
                      Icons.timer_outlined,
                      Colors.orangeAccent,
                    ),
                    _buildReminderItem(
                      "دفعة لابتوب HP - سارة خالد",
                      "موعد السداد اليوم!",
                      "10 مايو",
                      Icons.notification_important_outlined,
                      Colors.redAccent,
                    ),
                    _buildReminderItem(
                      "قسط سماعات Sony - فهد منصور",
                      "متبقي أسبوع واحد",
                      "17 مايو",
                      Icons.calendar_today_outlined,
                      AppColors.primary,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ويدجت لتفعيل/تعطيل إشعارات النظام
  Widget _buildNotificationToggle() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.fieldFill,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: AppColors.background,
            child: Icon(Icons.notifications_active_outlined,
                color: AppColors.primary),
          ),
          const SizedBox(width: 15),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("إشعارات النظام",
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold)),
                Text("تنبيه تلقائي قبل السداد بـ 48 ساعة",
                    style: TextStyle(
                        color: AppColors.textGrey, fontSize: 11)),
              ],
            ),
          ),
          Switch(
            value: true,
            onChanged: (val) {},
            activeColor: AppColors.primary,
          ),
        ],
      ),
    );
  }

  // ويدجت لبناء عنصر التذكير الواحد
  Widget _buildReminderItem(
      String title, String subtitle, String date, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        border: Border(right: BorderSide(color: color, width: 4)),
        color: AppColors.fieldFill,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(15),
          bottomLeft: Radius.circular(15),
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14)),
                const SizedBox(height: 4),
                Text(subtitle,
                    style: TextStyle(
                        color: color.withOpacity(0.8), fontSize: 11)),
              ],
            ),
          ),
          Text(date,
              style: const TextStyle(
                  color: AppColors.textGrey,
                  fontSize: 12,
                  fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}