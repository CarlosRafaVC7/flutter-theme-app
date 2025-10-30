import 'package:flutter/material.dart';
import 'theme.dart';

/// Temas básicos de la aplicación
class AppTheme {
  
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primarySwatch: Colors.blue,
      colorScheme: const ColorScheme.light(
        primary: AppColors.lightPrimary,
        secondary: AppColors.lightSecondary,
      ),
      extensions: const <ThemeExtension<dynamic>>[
        AppThemeExtension.light,
      ],
    );
  }
  
  /// Tema oscuro
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primarySwatch: Colors.lightBlue,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.darkPrimary,
        secondary: AppColors.darkSecondary,
      ),
      extensions: const <ThemeExtension<dynamic>>[
        AppThemeExtension.dark,
      ],
    );
  }
}