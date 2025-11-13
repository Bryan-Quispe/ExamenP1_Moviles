import 'package:flutter/material.dart';
import 'esquema_color.dart';
import 'tema_appbar.dart';
import 'tema_botones.dart';
import 'tema_fondo.dart';
import 'tema_formulario.dart';
import 'tipografia.dart';

/// Define el tema general de la aplicación.
class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: AppColors.background,
      appBarTheme: AppAppBarTheme.theme,
      textTheme: AppTypography.textTheme,
      elevatedButtonTheme: ButtonThemes.elevatedButtonTheme,
      outlinedButtonTheme: ButtonThemes.outlinedButtonTheme,
      textButtonTheme: ButtonThemes.textButtonTheme,
      cardTheme: BackgroundTheme.cardTheme,
      dialogTheme: BackgroundTheme.dialogTheme,
      inputDecorationTheme: FormTheme.inputDecorationTheme,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        onPrimary: AppColors.onPrimary,
        secondary: AppColors.secondary,
        onSecondary: AppColors.onSecondary,
        surface: AppColors.surface,
        onSurface: AppColors.onSurface,
        background: AppColors.background,
        onBackground: AppColors.onBackground,
        error: AppColors.error,
        onError: AppColors.onError,
      ),
    );
  }
}
