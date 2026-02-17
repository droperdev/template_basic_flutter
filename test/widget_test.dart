import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:form_test/domain/repositories/locale_repository.dart';
import 'package:form_test/domain/repositories/theme_repository.dart';
import 'package:form_test/main.dart';

import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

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
  setUp(() async {
    sl.reset();
    sl.registerSingleton<LocaleRepository>(MockLocaleRepository());
    sl.registerSingleton<ThemeRepository>(MockThemeRepository());

    sl.registerFactory(() => MockLocaleRepository());
    sl.registerFactory(() => MockThemeRepository());
  });

  tearDown(() async {
    await sl.reset();
  });
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());
    
    await tester.pumpAndSettle();

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
