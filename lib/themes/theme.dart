import 'package:flutter/material.dart';

class AppColors {
  static const Color lightPrimary = Colors.blue;
  static const Color lightSecondary = Colors.orange;
  
  static const Color darkPrimary = Colors.lightBlue;
  static const Color darkSecondary = Colors.deepOrange;
}

@immutable
class AppThemeExtension extends ThemeExtension<AppThemeExtension> {
  final Color? customColor;
  
  const AppThemeExtension({this.customColor});
  
  @override
  AppThemeExtension copyWith({Color? customColor}) {
    return AppThemeExtension(
      customColor: customColor ?? this.customColor,
    );
  }
  
  @override
  AppThemeExtension lerp(ThemeExtension<AppThemeExtension>? other, double t) {
    if (other is! AppThemeExtension) return this;
    return AppThemeExtension(
      customColor: Color.lerp(customColor, other.customColor, t),
    );
  }
  
  static const AppThemeExtension light = AppThemeExtension(
    customColor: Colors.green,
  );
  
  static const AppThemeExtension dark = AppThemeExtension(
    customColor: Colors.lightGreen,
  );
}