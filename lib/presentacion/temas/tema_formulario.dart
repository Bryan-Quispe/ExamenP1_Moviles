import 'package:flutter/material.dart';
import 'esquema_color.dart';

/// Define el tema para los campos de formulario.
class FormTheme {
  static final inputDecorationTheme = InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.0),
      borderSide: const BorderSide(
        color: AppColors.primary,
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.0),
      borderSide: const BorderSide(
        color: AppColors.primary,
        width: 2.0,
      ),
    ),
    labelStyle: const TextStyle(
      color: AppColors.onBackground,
    ),
  );
}
