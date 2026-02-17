
import 'package:flutter/material.dart';
import 'package:form_test/data/datasources/local_data_source.dart';
import 'package:form_test/domain/repositories/theme_repository.dart';

class ThemeRepositoryImpl implements ThemeRepository {
  final LocalDataSource _dataSource;

  ThemeRepositoryImpl(this._dataSource);

  @override
  Future<ThemeMode> getThemeMode() => _dataSource.getThemeMode();

  @override
  Future<void> saveThemeMode(ThemeMode mode) => _dataSource.saveThemeMode(mode);
}