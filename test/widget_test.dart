import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/main.dart';

void main() {
  testWidgets('Cek tampilan halaman Login', (tester) async {
    // Build aplikasi, lalu trigger frame.
    await tester.pumpWidget(const TaskMateApp());

    // Terdapat Form, icon TaskAlt, dan tombol Masuk
    expect(find.byType(Form), findsOneWidget);
    expect(find.byIcon(Icons.task_alt), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'Masuk'), findsOneWidget);
  });
}
