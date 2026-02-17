import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:form_test/data/datasources/local_data_source.dart';

void main() {
  group('LocalDataSource', () {
    test('saves and retrieves locale', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final ds = LocalDataSource(prefs);

      await ds.saveLocale(const Locale('es'));
      final locale = await ds.getLocale();

      expect(locale?.languageCode, 'es');
    });

    test('saves and retrieves theme mode', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final ds = LocalDataSource(prefs);

      await ds.saveThemeMode(ThemeMode.dark);
      final mode = await ds.getThemeMode();

      expect(mode, ThemeMode.dark);
    });
  });
}
