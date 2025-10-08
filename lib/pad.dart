import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pad/core/routes/app_router.dart';
import 'package:pad/core/theme/app_theme.dart';
import 'package:pad/core/theme/theme_cubit.dart';
import 'package:pad/features/chat/presentation/bloc/chat_bloc.dart';
import 'package:pad/features/home/presentation/bloc/property_bloc.dart';
import 'package:pad/features/onboarding/presentation/bloc/onboarding_bloc.dart';
import 'package:pad/features/search/presentation/bloc/search_bloc.dart';
import 'package:pad/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:pad/features/splash/presentation/splash_page.dart';
import 'package:pad/service_locator.dart';

class HouseHuntApp extends StatelessWidget {
  const HouseHuntApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<ThemeCubit>()..loadTheme()),
        BlocProvider(create: (context) => sl<OnboardingBloc>()),
        BlocProvider(create: (context) => sl<PropertyBloc>()),
        BlocProvider(create: (context) => sl<ChatBloc>()),
        BlocProvider(create: (context) => sl<SettingsBloc>()),
        BlocProvider(create: (context) => sl<SearchBloc>()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, thememode) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.lightTheme,
            themeMode: thememode,
            home: const SplashPage(),
            onGenerateRoute: AppRouter.generateRoute,
          );
        },
      ),
    );
  }
}
