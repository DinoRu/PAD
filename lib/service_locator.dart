import 'package:get_it/get_it.dart';
import 'package:pad/core/theme/theme_cubit.dart';
import 'package:pad/features/chat/presentation/bloc/chat_bloc.dart';
import 'package:pad/features/home/presentation/bloc/property_bloc.dart';
import 'package:pad/features/onboarding/presentation/bloc/onboarding_bloc.dart';
import 'package:pad/features/search/presentation/bloc/search_bloc.dart';
import 'package:pad/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  // External dependencies
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // Cubits
  sl.registerFactory<ThemeCubit>(() => ThemeCubit(sl()));

  // Blocs
  sl.registerFactory(() => OnboardingBloc());
  sl.registerFactory(() => PropertyBloc());
  sl.registerFactory(() => ChatBloc());
  sl.registerFactory(() => SettingsBloc());
  sl.registerFactory(() => SearchBloc());
}
