import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:form_test/l10n/app_localizations.dart';
import 'package:form_test/presentation/settings/cubit/locale_cubit.dart';
import 'package:form_test/presentation/settings/cubit/theme_cubit.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(l10n.language, style: Theme.of(context).textTheme.titleMedium),
                _LanguageDropdown(l10n: l10n),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(l10n.darkMode, style: Theme.of(context).textTheme.titleMedium),
                _ThemeSwitch(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _LanguageDropdown extends StatelessWidget {
  final AppLocalizations l10n;

  const _LanguageDropdown({required this.l10n});

  @override
  Widget build(BuildContext context) {
    final currentCode = context.select<LocaleCubit, String>(
      (cubit) => (cubit.state ?? Localizations.localeOf(context)).languageCode,
    );

    return DropdownButton<String>(
      value: currentCode,
      items: [
        DropdownMenuItem(value: 'en', child: Text(l10n.english)),
        DropdownMenuItem(value: 'es', child: Text(l10n.spanish)),
      ],
      onChanged: (value) {
        if (value != null) {
          context.read<LocaleCubit>().setLocale(Locale(value));
        }
      },
    );
  }
}

class _ThemeSwitch extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final themeMode = context.select((ThemeCubit c) => c.state);
    final isDark = themeMode == ThemeMode.dark;

    return Switch(
      value: isDark,
      onChanged: (v) => v ? context.read<ThemeCubit>().setDark() : context.read<ThemeCubit>().setLight(),
    );
  }
}
