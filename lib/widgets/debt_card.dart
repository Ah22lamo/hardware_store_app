import 'package:flutter/material.dart';
import '../core/app_colors.dart';

class DebtCard extends StatelessWidget {
  final String name;
  final String amount;
  final String date;
  final String status;

  const DebtCard({
    super.key,
    required this.name,
    required this.amount,
    required this.date,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    // 1. تحديد لون الحالة (متأخر، مدفوع، إلخ)
    Color statusColor = status == "متأخر"
        ? Colors.redAccent
        : (status == "مدفوع" ? Colors.greenAccent : Colors.orangeAccent);

    // 2. تصميم البطاقة
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.fieldFill,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: statusColor.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          // أيقونة الشخص مع لون الحالة
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.person_outline_rounded,
                color: statusColor, size: 24),
          ),
          const SizedBox(width: 15),
          // اسم المدين وتاريخ الاستحقاق
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15)),
                const SizedBox(height: 4),
                Text(date,
                    style: const TextStyle(
                        color: AppColors.textGrey, fontSize: 11)),
              ],
            ),
          ),
          // المبلغ وحالة الدين
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text("$amount ر.س",
                  style: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(status,
                  style: TextStyle(
                      color: statusColor,
                      fontSize: 10,
                      fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }
}