import 'package:flutter/material.dart';
import '../colors.dart';
import '../data.dart';
import '../widgets/live.dart';
import 'home_screen.dart';
import 'register_screen.dart';

// شاشة تسجيل الدخول
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void login() {
    String username = usernameController.text.trim();
    String password = passwordController.text.trim();

    // حقل فارغ
    if (username.isEmpty || password.isEmpty) {
      showMessage(context, t('الرجاء تعبئة جميع الحقول', 'Please fill in all fields'));
      return;
    }

    bool found = users.any(
      (u) => u['username'] == username && u['password'] == password,
    );

    // بيانات غير صحيحة
    if (!found) {
      showMessage(
        context,
        t('اسم المستخدم أو كلمة المرور غير صحيحة',
            'Wrong username or password'),
      );
      return;
    }

    currentUser = username;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomeScreen()),
    );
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
          body: SafeArea(
            child: Column(
              children: [
                // زر تبديل اللغة
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: TextButton.icon(
                      onPressed: toggleLanguage,
                      icon: const Icon(Icons.language, color: mint),
                      label: Text(
                        t('English', 'العربية'),
                        style: const TextStyle(color: mint),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 28),
                      child: Column(
                        children: [
                          const Icon(Icons.terrain, size: 70, color: mint),
                          const SizedBox(height: 12),
                          Text(
                            t('تسجيل الدخول', 'Login'),
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            t('مرحبًا بك في قمم عسير', 'Welcome to Asir Peaks'),
                            style: const TextStyle(color: mist),
                          ),
                          const SizedBox(height: 32),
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
                            onPressed: login,
                            child: Text(t('دخول', 'Login'),
                                style: const TextStyle(fontSize: 18)),
                          ),
                          const SizedBox(height: 10),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const RegisterScreen()),
                              );
                            },
                            child: Text(
                              t('ليس لديك حساب؟ أنشئ حسابًا',
                                  "Don't have an account? Sign up"),
                              style: const TextStyle(color: sand),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
