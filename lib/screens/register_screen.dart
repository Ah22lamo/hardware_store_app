import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../widgets/custom_input.dart';
import 'main_layout.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  // ✅ تعريف المتحكمات
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
  final TextEditingController _confirmPassController = TextEditingController();

  @override
  void dispose() {
    // ✅ تنظيف الذاكرة عند إغلاق الشاشة
    _userController.dispose();
    _passController.dispose();
    _confirmPassController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 30),
              const CircleAvatar(
                radius: 50,
                backgroundColor: AppColors.fieldFill,
                child: Icon(Icons.admin_panel_settings_rounded,
                    size: 60, color: AppColors.primary),
              ),
              const SizedBox(height: 25),
              const Text(
                "إعداد مدير النظام",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                "أهلاً بك! قم بتعيين بيانات الدخول الخاصة بك لبدء إدارة متجرك.",
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textGrey, fontSize: 14),
              ),
              const SizedBox(height: 40),

              // ✅ الحقول مع المتحكمات
              CustomInput(
                hint: "اسم المستخدم الجديد",
                icon: Icons.person,
                controller: _userController,
              ),
              const SizedBox(height: 15),
              CustomInput(
                hint: "تعيين كلمة المرور",
                icon: Icons.lock,
                isPassword: true,
                controller: _passController,
              ),
              const SizedBox(height: 15),
              CustomInput(
                hint: "تأكيد كلمة المرور",
                icon: Icons.verified_user_outlined,
                isPassword: true,
                controller: _confirmPassController,
              ),
              const SizedBox(height: 40),

              _buildSetupButton(context),
              const SizedBox(height: 20),

              const Text(
                "ملاحظة: هذه البيانات سيتم استخدامها في كل مرة تفتح فيها التطبيق.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.amberAccent, fontSize: 11),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSetupButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          // ✅ تحقق من المدخلات
          if (_userController.text.isEmpty || _passController.text.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("يرجى ملء جميع الحقول")),
            );
            return;
          }
          if (_passController.text != _confirmPassController.text) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("كلمات المرور غير متطابقة")),
            );
            return;
          }

          // ✅ الانتقال للرئيسية بعد نجاح الإدخال
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const MainLayout()),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          elevation: 5,
        ),
        child: const Text(
          "حفظ وإعداد الحساب",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}