import 'package:flutter_test/flutter_test.dart';
import 'package:asir_peaks/main.dart';

void main() {
  testWidgets('الشاشة الافتتاحية تظهر اسم التطبيق', (WidgetTester tester) async {
    await tester.pumpWidget(const AsirApp());

    // ننتظر انتهاء حركة الظهور
    await tester.pump(const Duration(seconds: 2));

    expect(find.text('قمم عسير'), findsOneWidget);
    expect(find.text('Asir Peaks'), findsOneWidget);
  });
}
