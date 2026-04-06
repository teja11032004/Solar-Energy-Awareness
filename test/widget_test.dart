import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:login/main.dart';

void main() {
  testWidgets('App starts and shows SplashScreen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Check for a unique element in SplashScreen or title
    expect(find.byType(MaterialApp), findsOneWidget);
    
    // SplashScreen has a 2-second timer. We need to wait for it or settle it.
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
  });
}
