import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:form_test/core/theme/app_theme.dart';
import 'package:form_test/data/datasources/local_data_source.dart';
import 'package:form_test/data/repositories/locale_repository_impl.dart';
import 'package:form_test/data/repositories/theme_repository_impl.dart';
import 'package:form_test/domain/repositories/locale_repository.dart';
import 'package:form_test/domain/repositories/theme_repository.dart';
import 'package:form_test/l10n/app_localizations.dart';
import 'package:form_test/presentation/form/bloc/form_register_bloc.dart';
import 'package:form_test/presentation/form/screen/form_screen.dart';
import 'package:form_test/presentation/settings/screen/settings_screen.dart';
import 'package:form_test/presentation/settings/cubit/locale_cubit.dart';
import 'package:form_test/presentation/settings/cubit/theme_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final localDataSource = LocalDataSource(prefs);
  final localeRepository = LocaleRepositoryImpl(localDataSource);
  final themeRepository = ThemeRepositoryImpl(localDataSource);

  runApp(MyApp(
    localeRepository: localeRepository,
    themeRepository: themeRepository,
  ));
}

class MyApp extends StatelessWidget {
  final LocaleRepository localeRepository;
  final ThemeRepository themeRepository;

  const MyApp({
    super.key,
    required this.localeRepository,
    required this.themeRepository,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => FormRegisterBloc()),
        BlocProvider(create: (_) => LocaleCubit(localeRepository)),
        BlocProvider(create: (_) => ThemeCubit(themeRepository)),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return BlocBuilder<LocaleCubit, Locale?>(
            builder: (context, locale) {
              return MaterialApp(
                title: 'Demo Form',
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: themeMode,
                home: const HomePage(),
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                supportedLocales: AppLocalizations.supportedLocales,
                locale: locale,
              );
            },
          );
        },
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) => setState(() => _selectedIndex = index);

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      const FormScreen(),
      const SettingsScreen(),
    ];

    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(icon: const Icon(Icons.list), label: l10n.appTitle),
          BottomNavigationBarItem(icon: const Icon(Icons.settings), label: l10n.settings),
        ],
      ),
    );
  }
}
