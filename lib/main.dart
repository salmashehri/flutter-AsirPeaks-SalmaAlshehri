import 'package:flutter/material.dart';
import 'colors.dart';
import 'data.dart';
import 'screens/intro_screen.dart';

void main() {
  runApp(const AsirApp());
}

class AsirApp extends StatelessWidget {
  const AsirApp({super.key});

  @override
  Widget build(BuildContext context) {
    // نعيد بناء التطبيق لما تتغير اللغة عشان يتغير اتجاه الشاشة
    return ValueListenableBuilder<String>(
      valueListenable: lang,
      builder: (context, language, child) {
        return MaterialApp(
          title: 'Asir Peaks',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.dark,
            colorScheme: ColorScheme.fromSeed(
              seedColor: mint,
              brightness: Brightness.dark,
            ).copyWith(primary: mint),
            scaffoldBackgroundColor: bg,
            appBarTheme: const AppBarTheme(
              backgroundColor: bg,
              foregroundColor: Colors.white,
              elevation: 0,
              centerTitle: true,
            ),
          ),
          // عربي: من اليمين لليسار، إنجليزي: من اليسار لليمين
          builder: (context, child) {
            return Directionality(
              textDirection:
                  language == 'ar' ? TextDirection.rtl : TextDirection.ltr,
              child: child!,
            );
          },
          home: const IntroScreen(),
        );
      },
    );
  }
}
