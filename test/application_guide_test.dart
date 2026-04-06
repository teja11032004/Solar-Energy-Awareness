import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:login/screens/application_guide_screen.dart';

void main() {
  Widget createWidgetUnderTest({ThemeMode themeMode = ThemeMode.light}) {
    return MaterialApp(
      themeMode: themeMode,
      theme: ThemeData(brightness: Brightness.light),
      darkTheme: ThemeData(brightness: Brightness.dark),
      home: const ApplicationGuideScreen(),
      routes: {
        '/home': (context) => const Scaffold(body: Text('Home Page')),
        '/schemes': (context) => const Scaffold(body: Text('Schemes Page')),
      },
    );
  }

  testWidgets('ApplicationGuideScreen renders correctly in Light Mode', (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest());
    expect(find.text('Application Guide'), findsOneWidget);
    expect(find.text('How to Apply'), findsOneWidget);
    expect(find.text('Application Steps'), findsOneWidget);
    expect(find.text('Call Support'), findsOneWidget);
    expect(find.text('Visit Portal'), findsOneWidget);
  });

  testWidgets('ApplicationGuideScreen renders correctly in Dark Mode', (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest(themeMode: ThemeMode.dark));
    expect(find.text('Application Guide'), findsOneWidget);
  });

  testWidgets('ApplicationGuideScreen accessibility labels are present', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 2000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    expect(find.byTooltip('Back'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp(r'Step 1:.*')), findsOneWidget);
    
    expect(find.bySemanticsLabel('Call Support').first, findsOneWidget);
    expect(find.bySemanticsLabel('Visit Official Portal').first, findsOneWidget);
  });

  testWidgets('ApplicationGuideScreen responsiveness check', (WidgetTester tester) async {
    // Tablet size
    tester.view.physicalSize = const Size(1200, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pumpAndSettle();

    expect(find.text('Application Guide'), findsOneWidget);
  });
}
