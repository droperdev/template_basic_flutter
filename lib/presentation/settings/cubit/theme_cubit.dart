import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';

import '../../../domain/repositories/theme_repository.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  final ThemeRepository _repository;

  ThemeCubit(this._repository) : super(ThemeMode.system) {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final mode = await _repository.getThemeMode();
    emit(mode);
  }

  Future<void> setLight() async {
    emit(ThemeMode.light);
    await _repository.saveThemeMode(ThemeMode.light);
  }

  Future<void> setDark() async {
    emit(ThemeMode.dark);
    await _repository.saveThemeMode(ThemeMode.dark);
  }

  Future<void> setSystem() async {
    emit(ThemeMode.system);
    await _repository.saveThemeMode(ThemeMode.system);
  }

  Future<void> toggle() async {
    final newMode = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    emit(newMode);
    await _repository.saveThemeMode(newMode);
  }
}
