import 'package:form_test/data/datasources/local_data_source.dart';
import 'package:form_test/data/repositories/locale_repository_impl.dart';
import 'package:form_test/data/repositories/theme_repository_impl.dart';
import 'package:form_test/domain/repositories/locale_repository.dart';
import 'package:form_test/domain/repositories/theme_repository.dart';
import 'package:form_test/presentation/settings/cubit/locale_cubit.dart';
import 'package:form_test/presentation/settings/cubit/theme_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> init() async {

  final sharedPreferences = await SharedPreferences.getInstance();

  sl.registerSingleton<SharedPreferences>(sharedPreferences);

  sl.registerLazySingleton(() => LocalDataSource(sl()));

  sl.registerLazySingleton<ThemeRepository>(() => ThemeRepositoryImpl(sl()));
  sl.registerLazySingleton<LocaleRepository>(() => LocaleRepositoryImpl(sl()));

  sl.registerFactory(() => ThemeCubit(sl()));
  sl.registerFactory(() => LocaleCubit(sl()));
}
