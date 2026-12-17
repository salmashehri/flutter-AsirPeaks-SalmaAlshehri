import 'package:flutter/material.dart';
import '../colors.dart';
import '../data.dart';
import '../widgets/live.dart';

// شاشة إنشاء حساب
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void register() {
    String username = usernameController.text.trim();
    String password = passwordController.text.trim();

    // حقل فارغ
    if (username.isEmpty || password.isEmpty) {
      showMessage(context, t('الرجاء تعبئة جميع الحقول', 'Please fill in all fields'));
      return;
    }

    // اسم المستخدم مسجل من قبل
    bool exists = users.any((u) => u['username'] == username);
    if (exists) {
      showMessage(
        context,
        t('اسم المستخدم مسجّل مسبقًا، اختر اسمًا آخر',
            'This username is already registered, choose another one'),
      );
      return;
    }

    users.add({'username': username, 'password': password});

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(t('تم إنشاء الحساب، يمكنك تسجيل الدخول',
            'Account created, you can log in now')),
      ),
    );
    Navigator.pop(context);
  }

  InputDecoration fieldStyle(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: panel,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Live(
      builder: (context) {
        return Scaffold(
          appBar: AppBar(title: Text(t('حساب جديد', 'New Account'))),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Column(
              children: [
                const SizedBox(height: 10),
                const Icon(Icons.hiking, size: 70, color: sand),
                const SizedBox(height: 12),
                Text(
                  t('ابدأ رحلتك', 'Start your journey'),
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),
                TextField(
                  controller: usernameController,
                  decoration: fieldStyle(
                    t('اسم المستخدم', 'Username'),
                    Icons.person_outline,
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: fieldStyle(
                    t('كلمة المرور', 'Password'),
                    Icons.lock_outline,
                  ),
                ),
                const SizedBox(height: 28),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: mint,
                    foregroundColor: bg,
                    minimumSize: const Size.fromHeight(54),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: register,
                  child: Text(t('إنشاء الحساب', 'Create account'),
                      style: const TextStyle(fontSize: 18)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
