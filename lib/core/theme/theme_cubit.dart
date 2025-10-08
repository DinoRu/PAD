import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'cubit/theme_state.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  final SharedPreferences _prefs;
  static const _themeKey = 'theme_mode';

  ThemeCubit(this._prefs) : super(ThemeMode.system);

  void loadTheme() {
    final savedTheme = _prefs.getString(_themeKey);
    if (savedTheme != null) {
      emit(_getThemeMode(savedTheme));
    }
  }

  void toggleTheme() {
    final newTheme = state == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;

    _prefs.setString(_themeKey, newTheme.name);
    emit(newTheme);
  }

  void setTheme(ThemeMode themeMode) {
    _prefs.setString(_themeKey, themeMode.name);
    emit(themeMode);
  }

  ThemeMode _getThemeMode(String theme) {
    switch (theme) {
      case 'dark':
        return ThemeMode.dark;

      case 'light':
        return ThemeMode.light;

      default:
        return ThemeMode.system;
    }
  }
}
