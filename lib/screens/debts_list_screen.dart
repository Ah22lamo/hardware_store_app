import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../widgets/debt_card.dart';
import '../widgets/main_drawer.dart';
import 'add_debt_screen.dart'; // تأكد من وجود هذا الاستيراد

class DebtsListScreen extends StatelessWidget {
  const DebtsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      // استخدام المنيو الموحد
      drawer: const MainDrawer(),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "سجل المديونيات",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,

        // زر لفتح المنيو الجانبي
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: AppColors.primary),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),

      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              _buildDebtStats(), // ملخص مالي علوي
              const SizedBox(height: 20),
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  children: const [
                    DebtCard(
                        name: "أحمد منصور",
                        amount: "3,500",
                        date: "2024/05/10",
                        status: "متأخر"),
                    DebtCard(
                        name: "سلمان الفارس",
                        amount: "1,200",
                        date: "2024/06/15",
                        status: "قيد الانتظار"),
                    DebtCard(
                        name: "متجر التقنية",
                        amount: "8,900",
                        date: "2024/04/20",
                        status: "مدفوع"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      // الزر العائم مكانه الصحيح داخل الـ Scaffold
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddDebtScreen()),
          );
        },
        child: const Icon(Icons.post_add_rounded,
            color: Colors.black, size: 30),
      ),
    );
  }

  // دالة بناء صندوق الإحصائيات
  Widget _buildDebtStats() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("إجمالي المستحقات",
                  style: TextStyle(color: AppColors.textGrey, fontSize: 14)),
              SizedBox(height: 5),
              Text("13,600 ر.س",
                  style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 24,
                      fontWeight: FontWeight.bold)),
            ],
          ),
          Icon(Icons.trending_up_rounded,
              color: AppColors.primary, size: 40),
        ],
      ),
    );
  }
}