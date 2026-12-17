import 'package:flutter/material.dart';

// رسم الجبال في الشاشة الافتتاحية بالكود
class MountainPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // الجبال البعيدة
    final back = Path()
      ..moveTo(0, h * 0.78)
      ..lineTo(w * 0.18, h * 0.60)
      ..lineTo(w * 0.36, h * 0.74)
      ..lineTo(w * 0.58, h * 0.54)
      ..lineTo(w * 0.80, h * 0.72)
      ..lineTo(w, h * 0.62)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(back, Paint()..color = const Color(0xFF1B4D40));

    // الجبال الوسطى
    final middle = Path()
      ..moveTo(0, h * 0.86)
      ..lineTo(w * 0.25, h * 0.70)
      ..lineTo(w * 0.45, h * 0.84)
      ..lineTo(w * 0.70, h * 0.66)
      ..lineTo(w, h * 0.84)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(middle, Paint()..color = const Color(0xFF133428));

    // الجبال القريبة
    final front = Path()
      ..moveTo(0, h * 0.93)
      ..lineTo(w * 0.30, h * 0.82)
      ..lineTo(w * 0.55, h * 0.93)
      ..lineTo(w * 0.85, h * 0.80)
      ..lineTo(w, h * 0.92)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(front, Paint()..color = const Color(0xFF0A1F18));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
