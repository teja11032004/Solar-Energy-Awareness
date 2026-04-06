import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:login/screens/govt_schemes_screen.dart';
import 'package:login/data/scheme_data.dart';

void main() {
  testWidgets('GovtSchemesScreen shows loading indicator initially', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: GovtSchemesScreen()));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
  });

  testWidgets('GovtSchemesScreen displays schemes after loading', (WidgetTester tester) async {
    // Set a larger surface size to ensure items are rendered
    tester.view.physicalSize = const Size(1080, 1920);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(const MaterialApp(home: GovtSchemesScreen()));
    
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    
    expect(find.text('Active Solar Schemes Available'), findsOneWidget);
    
    // Check for the first scheme title
    expect(find.textContaining(StaticSchemeData.schemes.first.title), findsOneWidget);
  });

  testWidgets('GovtSchemesScreen search filters correctly', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 1920);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(const MaterialApp(home: GovtSchemesScreen()));
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    final searchField = find.byType(TextField);
    await tester.enterText(searchField, 'PM-KUSUM');
    
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();

    expect(find.textContaining('PM-KUSUM Solar Pump Scheme'), findsOneWidget);
  });

  testWidgets('GovtSchemesScreen shows empty state when no results found', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: GovtSchemesScreen()));
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    final searchField = find.byType(TextField);
    await tester.enterText(searchField, 'NonExistentSchemeName123');
    
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();

    expect(find.text('No schemes found for the selected filters.'), findsOneWidget);
  });

  testWidgets('GovtSchemesScreen filter chips work', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 1920);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(const MaterialApp(home: GovtSchemesScreen()));
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    final loansChip = find.text('Loans');
    await tester.tap(loansChip);
    await tester.pumpAndSettle();

    final loanSchemesCount = StaticSchemeData.schemes.where((s) => s.type == 'Loans').length;
    expect(find.text('$loanSchemesCount Schemes'), findsOneWidget);
  });
}
