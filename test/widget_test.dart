import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// 1. Pastikan import ke main.dart ini sudah benar
import 'package:selfservice_laundry/main.dart';

void main() {
  testWidgets('Counter infiltration test', (WidgetTester tester) async {
    // 2. Nama di sini HARUS SAMA dengan nama class di main.dart
    await tester.pumpWidget(const LaundrySelfServiceApp());

    expect(find.text('0'), findsOneWidget);
  });
}
