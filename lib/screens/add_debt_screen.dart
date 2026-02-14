import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../widgets/custom_input.dart';

class AddDebtScreen extends StatefulWidget {
  const AddDebtScreen({super.key});

  @override
  State<AddDebtScreen> createState() => _AddDebtScreenState();
}

class _AddDebtScreenState extends State<AddDebtScreen> {
  // ✅ تعريف المتحكمات لسحب البيانات من الحقول
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();

  @override
  void dispose() {
    // ✅ تنظيف الذاكرة عند إغلاق الشاشة
    _nameController.dispose();
    _phoneController.dispose();
    _amountController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "تسجيل دين جديد",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        // ✅ سهم العودة للخلف
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: AppColors.primary,
            size: 20,
          ),
        ),
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "بيانات العميل",
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 15),
              CustomInput(
                hint: "اسم المدين بالكامل",
                icon: Icons.person_add_alt_1_outlined,
                controller: _nameController,
              ),
              const SizedBox(height: 15),
              CustomInput(
                hint: "رقم الجوال",
                icon: Icons.phone_iphone_outlined,
                keyboardType: TextInputType.phone,
                controller: _phoneController,
              ),
              const SizedBox(height: 30),
              const Text(
                "تفاصيل المبلغ",
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 15),
              CustomInput(
                hint: "المبلغ الإجمالي",
                icon: Icons.money_outlined,
                keyboardType: TextInputType.number,
                controller: _amountController,
              ),
              const SizedBox(height: 15),
              CustomInput(
                hint: "تاريخ الاستحقاق (يوم/شهر/سنة)",
                icon: Icons.calendar_month_outlined,
                controller: _dateController,
              ),
              const SizedBox(height: 40),
              _buildSaveButton(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSaveButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () {
          // ✅ التحقق من أن الحقول ليست فارغة
          if (_nameController.text.isEmpty || _amountController.text.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("يرجى ملء الاسم والمبلغ على الأقل"),
                backgroundColor: Colors.redAccent,
              ),
            );
            return;
          }

          // ✅ سيتم إضافة كود الـ API هنا لاحقاً لحفظ البيانات في MySQL
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("تم حفظ بيانات الدين بنجاح"),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
            ),
          );

          Navigator.pop(context); // العودة للشاشة السابقة بعد الحفظ
        },
        icon: const Icon(Icons.save_outlined, color: Colors.black),
        label: const Text(
          "حفظ البيانات",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }
}