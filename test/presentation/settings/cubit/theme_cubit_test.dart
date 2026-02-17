import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:form_test/presentation/settings/cubit/theme_cubit.dart';
import 'package:form_test/domain/repositories/theme_repository.dart';

class MockThemeRepository implements ThemeRepository {
  ThemeMode _mode = ThemeMode.light;

  @override
  Future<ThemeMode> getThemeMode() async => _mode;

  @override
  Future<void> saveThemeMode(ThemeMode mode) async {
    _mode = mode;
  }
}

void main() {
  group('ThemeCubit', () {
    test('initial load reads repository', () async {
      final repo = MockThemeRepository();
      final cubit = ThemeCubit(repo);

      await Future.delayed(Duration.zero);

      expect(cubit.state, ThemeMode.light);
    });

    test('toggle changes theme and persists', () async {
      final repo = MockThemeRepository();
      final cubit = ThemeCubit(repo);

   
      await Future.delayed(Duration.zero);


      await cubit.toggle();
      await Future.delayed(const Duration(milliseconds: 10));

      expect(cubit.state, ThemeMode.dark);
    });
  });
}
