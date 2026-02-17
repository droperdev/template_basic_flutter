import 'package:flutter_test/flutter_test.dart';
import 'package:form_test/presentation/settings/cubit/locale_cubit.dart';
import 'package:form_test/domain/repositories/locale_repository.dart';
import 'package:flutter/material.dart';

class MockLocaleRepository implements LocaleRepository {
  Locale? _locale;

  @override
  Future<Locale?> getLocale() async => _locale;

  @override
  Future<void> saveLocale(Locale locale) async {
    _locale = locale;
  }
}

void main() {
  test('LocaleCubit loads from repository', () async {
    final repo = MockLocaleRepository();
    await repo.saveLocale(const Locale('es'));
    final cubit = LocaleCubit(repo);

    await Future.delayed(Duration.zero);

    expect(cubit.state?.languageCode, 'es');
  });
}
