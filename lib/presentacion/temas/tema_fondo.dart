import 'package:flutter/material.dart';
import 'esquema_color.dart';

/// Define el tema para los fondos, como tarjetas y diálogos.
class BackgroundTheme {
  // Corregido: Se cambió CardTheme por CardThemeData
  static final cardTheme = CardThemeData(
    elevation: 4.0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12.0),
    ),
    color: AppColors.surface,
    margin: const EdgeInsets.all(8.0),
  );

  // Corregido: Se cambió DialogTheme por DialogThemeData
  static final dialogTheme = DialogThemeData(
    backgroundColor: AppColors.surface,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12.0),
    ),
  );
}
