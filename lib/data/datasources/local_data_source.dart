import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';

class LocalDataSource {
  final SharedPreferences _prefs;

  LocalDataSource(this._prefs);

  Future<Locale?> getLocale() async {
    final languageCode = _prefs.getString('locale_language');
    if (languageCode != null) {
      final countryCode = _prefs.getString('locale_country');
      return Locale(languageCode, countryCode);
    }
    return null;
  }

  Future<void> saveLocale(Locale locale) async {
    await _prefs.setString('locale_language', locale.languageCode);
    if (locale.countryCode != null) {
      await _prefs.setString('locale_country', locale.countryCode!);
    } else {
      await _prefs.remove('locale_country');
    }
  }

  Future<ThemeMode> getThemeMode() async {
    final modeString = _prefs.getString('theme_mode');
    if (modeString != null) {
      return ThemeMode.values.firstWhere(
        (e) => e.name == modeString,
        orElse: () => ThemeMode.system,
      );
    }
    return ThemeMode.system;
  }

  Future<void> saveThemeMode(ThemeMode mode) async {
    await _prefs.setString('theme_mode', mode.name);
  }
}