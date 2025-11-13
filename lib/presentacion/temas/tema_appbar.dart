import 'package:flutter/material.dart';
import 'esquema_color.dart';
import 'tipografia.dart';

/// Define el tema para el AppBar de la aplicación.
class AppAppBarTheme {
  static final theme = AppBarTheme(
    backgroundColor: AppColors.primary,
    elevation: 0, // Sin sombra para un look más plano
    centerTitle: true, // Centra el título como es común en Android
    titleTextStyle: AppTypography.textTheme.titleLarge?.copyWith(
      color: AppColors.onPrimary, // Asegura que el texto sea blanco
    ),
    iconTheme: const IconThemeData(
      color: AppColors.onPrimary, // Iconos blancos (ej. botón de menú)
    ),
  );
}
