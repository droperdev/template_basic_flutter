import 'dart:ui';

import '../../domain/repositories/locale_repository.dart';

import '../datasources/local_data_source.dart';

class LocaleRepositoryImpl implements LocaleRepository {
  final LocalDataSource _dataSource;

  LocaleRepositoryImpl(this._dataSource);

  @override
  Future<Locale?> getLocale() => _dataSource.getLocale();

  @override
  Future<void> saveLocale(Locale locale) => _dataSource.saveLocale(locale);
}