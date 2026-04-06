import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:login/screens/scheme_details_screen.dart';
import 'package:login/models/scheme_model.dart';

void main() {
  final testScheme = Scheme(
    id: '1',
    title: 'Test Solar Scheme',
    department: 'Ministry of Power',
    description: 'A test description for the scheme.',
    subsidy: '50% Subsidy',
    location: 'All India',
    type: 'Subsidy',
    tags: ['Solar', 'Test'],
    status: 'Active',
    appliedCount: '100 Applied',
    iconAsset: 'assets/icons/solar.png',
    details: 'This is a detailed description of the test scheme.',
    eligibility: ['Must be a resident', 'Must have land'],
    documents: ['ID Proof', 'Address Proof'],
    deadline: '2026-12-31',
    processingTime: '15 Days',
  );

  Widget createWidgetUnderTest({Scheme? scheme}) {
    return MaterialApp(
      home: SchemeDetailsScreen(scheme: scheme),
      routes: {
        '/home': (context) => const Scaffold(body: Text('Home Page')),
      },
    );
  }

  testWidgets('SchemeDetailsScreen renders scheme data correctly', (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest(scheme: testScheme));

    expect(find.text('Test Solar Scheme'), findsOneWidget);
    expect(find.text('Ministry of Power'), findsOneWidget);
    expect(find.text('50%'), findsOneWidget);
    expect(find.text('Eligibility Criteria'), findsOneWidget);
    expect(find.text('Must be a resident'), findsOneWidget);
    expect(find.text('ID Proof'), findsOneWidget);
    expect(find.text('Apply Now'), findsOneWidget);
  });

  testWidgets('SchemeDetailsScreen shows error when scheme is null', (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest(scheme: null));
    await tester.pumpAndSettle();

    expect(find.text('Scheme not found'), findsOneWidget);
    expect(find.byType(ElevatedButton), findsOneWidget);
  });

  testWidgets('SchemeDetailsScreen back button works', (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest(scheme: testScheme));

    final backButton = find.byTooltip('Back');
    expect(backButton, findsOneWidget);

    // In a real navigation scenario, we would test that the navigator pops.
    // For this test, we just verify it is clickable.
    await tester.tap(backButton);
    await tester.pumpAndSettle();
  });

  testWidgets('SchemeDetailsScreen download button shows snackbar', (WidgetTester tester) async {
    await tester.pumpWidget(createWidgetUnderTest(scheme: testScheme));

    final downloadButton = find.text('Download PDF');
    await tester.ensureVisible(downloadButton);
    await tester.tap(downloadButton);
    await tester.pump(); // Start animation
    expect(find.byType(SnackBar), findsOneWidget);
    expect(find.textContaining('Downloading scheme details PDF'), findsOneWidget);
  });
}
