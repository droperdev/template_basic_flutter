import 'dart:ui';

import 'package:bloc/bloc.dart';

import '../../../domain/repositories/locale_repository.dart';

class LocaleCubit extends Cubit<Locale?> {
  final LocaleRepository _repository;

  LocaleCubit(this._repository) : super(null) {
    _loadLocale();
  }

  Future<void> _loadLocale() async {
    final locale = await _repository.getLocale();
    emit(locale);
  }

  Future<void> setLocale(Locale? locale) async {
    emit(locale);
    if (locale != null) {
      await _repository.saveLocale(locale);
    }
  }
}
