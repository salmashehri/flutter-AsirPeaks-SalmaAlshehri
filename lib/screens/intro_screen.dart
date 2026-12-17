import 'package:flutter/material.dart';
import '../colors.dart';
import '../widgets/mountains.dart';
import 'login_screen.dart';

// الشاشة الافتتاحية: جبال مرسومة بالكود وحركة ظهور للنص
class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0E1A17), Color(0xFF1F5A4B)],
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(painter: MountainPainter()),
            ),
            // المحتوى في منتصف الشاشة
            SafeArea(
              child: Center(
                // حركة: ظهور تدريجي مع صعود بسيط
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.0, end: 1.0),
                  duration: const Duration(milliseconds: 1200),
                  curve: Curves.easeOut,
                  builder: (context, value, child) {
                    return Opacity(
                      opacity: value,
                      child: Transform.translate(
                        offset: Offset(0, 40 * (1 - value)),
                        child: child,
                      ),
                    );
                  },
                  child: const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.terrain, size: 90, color: mint),
                      SizedBox(height: 14),
                      Text(
                        'قمم عسير',
                        style: TextStyle(
                          fontSize: 44,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Asir Peaks',
                        style: TextStyle(
                          fontSize: 22,
                          letterSpacing: 3,
                          color: mint,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'دليلك السياحي إلى جبال الجنوب',
                        style: TextStyle(fontSize: 15, color: mist),
                      ),
                      SizedBox(height: 40),
                      Text(
                        'إعداد الطالبة: سلمى الشهري',
                        style: TextStyle(fontSize: 17, color: Colors.white),
                      ),
                      Text(
                        'Prepared by: Salma Alshehri',
                        style: TextStyle(fontSize: 15, color: mist),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // الزر في الأسفل
            SafeArea(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 36),
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: mint,
                      foregroundColor: bg,
                      minimumSize: const Size(240, 54),
                      shape: const StadiumBorder(),
                    ),
                    onPressed: () {
                      // انتقال بحركة تلاشي
                      Navigator.pushReplacement(
                        context,
                        PageRouteBuilder(
                          transitionDuration: const Duration(milliseconds: 600),
                          pageBuilder: (context, animation, secondary) =>
                              const LoginScreen(),
                          transitionsBuilder:
                              (context, animation, secondary, child) {
                            return FadeTransition(
                                opacity: animation, child: child);
                          },
                        ),
                      );
                    },
                    child: const Text('ابدأ الرحلة  |  Start',
                        style: TextStyle(fontSize: 18)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
