import 'package:flutter/material.dart';
import '../colors.dart';
import '../data.dart';
import '../widgets/live.dart';
import 'login_screen.dart';

// شاشة حسابي: فيها تبديل اللغة وتسجيل الخروج
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void logout(BuildContext context) {
    currentUser = '';
    favorites.value = {};
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Live(
      builder: (context) {
        final initial =
            currentUser.isEmpty ? '?' : currentUser[0].toUpperCase();

        return Scaffold(
          appBar: AppBar(title: Text(t('حسابي', 'My Account'))),
          body: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const SizedBox(height: 10),
              Center(
                child: CircleAvatar(
                  radius: 48,
                  backgroundColor: mint,
                  child: Text(
                    initial,
                    style: const TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      color: bg,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Center(
                child: Text(
                  currentUser,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 26),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: panel,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.favorite, color: Colors.redAccent),
                    const SizedBox(width: 12),
                    Expanded(child: Text(t('الأماكن المفضلة', 'Favorite places'))),
                    Text(
                      '${favorites.value.length}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              // تبديل اللغة (الميزة الإضافية)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: panel,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.language, color: mint),
                        const SizedBox(width: 12),
                        Text(t('لغة التطبيق', 'App language')),
                      ],
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: SegmentedButton<String>(
                        showSelectedIcon: false,
                        segments: const [
                          ButtonSegment(value: 'ar', label: Text('العربية')),
                          ButtonSegment(value: 'en', label: Text('English')),
                        ],
                        selected: {lang.value},
                        onSelectionChanged: (selection) {
                          lang.value = selection.first;
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  side: const BorderSide(color: Colors.redAccent),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () => logout(context),
                icon: const Icon(Icons.logout, color: Colors.redAccent),
                label: Text(
                  t('تسجيل الخروج', 'Logout'),
                  style: const TextStyle(color: Colors.redAccent, fontSize: 17),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
