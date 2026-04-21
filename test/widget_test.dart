import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cricet_manager/main.dart';

void main() {
  testWidgets('App starts and shows Title test', (WidgetTester tester) async {
    // 1. Build our app and trigger a frame.
    // We wrap HomePage in a MaterialApp so the test understands the styling
    await tester.pumpWidget(const MaterialApp(home: HomePage()));

    // 2. Verify that our game title exists.
    expect(find.text('CRIC_MANAGER'), findsOneWidget);

    // 3. Verify that the "NEW GAME" button is present.
    expect(find.text('NEW GAME'), findsOneWidget);
  });
}