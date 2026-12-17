import 'package:flutter/material.dart';
import '../data.dart';

// نستخدمه في كل شاشة عشان تتحدث تلقائيًا لما تتغير اللغة أو المفضلة
class Live extends StatelessWidget {
  final WidgetBuilder builder;

  const Live({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([lang, favorites]),
      builder: (context, child) {
        return builder(context);
      },
    );
  }
}
