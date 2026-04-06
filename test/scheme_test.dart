import 'package:flutter_test/flutter_test.dart';
import 'package:login/data/scheme_data.dart';

void main() {
  group('Scheme Data and Filtering Tests', () {
    test('Static scheme data should not be empty', () {
      expect(StaticSchemeData.schemes.isNotEmpty, true);
    });

    test('Filter by location: Andhra Pradesh', () {
      final schemes = StaticSchemeData.schemes.where((s) => s.location == 'Andhra Pradesh' || s.location == 'All States').toList();
      expect(schemes.any((s) => s.location == 'Andhra Pradesh'), true);
      expect(schemes.every((s) => s.location == 'Andhra Pradesh' || s.location == 'All States'), true);
    });

    test('Filter by type: Subsidy', () {
      final schemes = StaticSchemeData.schemes.where((s) => s.type == 'Subsidy').toList();
      expect(schemes.every((s) => s.type == 'Subsidy'), true);
    });

    test('Search by title: PM-KUSUM', () {
      final query = 'PM-KUSUM';
      final schemes = StaticSchemeData.schemes.where((s) => s.title.toLowerCase().contains(query.toLowerCase())).toList();
      expect(schemes.any((s) => s.title.contains('PM-KUSUM')), true);
    });

    test('Scheme model fields should be correctly populated', () {
      final scheme = StaticSchemeData.schemes.first;
      expect(scheme.id.isNotEmpty, true);
      expect(scheme.title.isNotEmpty, true);
      expect(scheme.eligibility.isNotEmpty, true);
      expect(scheme.documents.isNotEmpty, true);
    });
  });
}
