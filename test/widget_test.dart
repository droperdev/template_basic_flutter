import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:form_test/domain/repositories/locale_repository.dart';
import 'package:form_test/domain/repositories/theme_repository.dart';
import 'package:form_test/main.dart';

class MockLocaleRepository implements LocaleRepository {
  @override
  Future<Locale?> getLocale() async => null;

  @override
  Future<void> saveLocale(Locale locale) async {}
}

class MockThemeRepository implements ThemeRepository {
  @override
  Future<ThemeMode> getThemeMode() async => ThemeMode.light;

  @override
  Future<void> saveThemeMode(ThemeMode mode) async {}
}

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp(
      localeRepository: MockLocaleRepository(),
      themeRepository: MockThemeRepository(),
    ));

    
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
