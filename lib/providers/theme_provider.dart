import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Provider para manejar el estado del tema de la aplicación
class ThemeProvider extends ChangeNotifier {
  static const String _themeKey = 'app_theme_mode';
  
  ThemeMode _themeMode = ThemeMode.light;
  
  /// Getter para obtener el modo de tema actual
  ThemeMode get themeMode => _themeMode;
  
  /// Getter para verificar si el tema oscuro está activo
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  
  /// Getter para verificar si está usando el tema del sistema
  bool get isSystemMode => _themeMode == ThemeMode.system;
  
  /// Constructor que inicializa el tema desde las preferencias guardadas
  ThemeProvider() {
    _loadThemeFromPreferences();
  }
  
  /// Cambia el modo de tema y guarda la preferencia
  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode != mode) {
      _themeMode = mode;
      notifyListeners();
      await _saveThemeToPreferences();
    }
  }
  
  /// Alterna entre tema claro y oscuro
  Future<void> toggleTheme() async {
    final newMode = _themeMode == ThemeMode.dark 
        ? ThemeMode.light 
        : ThemeMode.dark;
    await setThemeMode(newMode);
  }
  
  /// Establece el tema del sistema
  Future<void> setSystemTheme() async {
    await setThemeMode(ThemeMode.system);
  }
  
  /// Establece el tema claro
  Future<void> setLightTheme() async {
    await setThemeMode(ThemeMode.light);
  }
  
  /// Establece el tema oscuro
  Future<void> setDarkTheme() async {
    await setThemeMode(ThemeMode.dark);
  }
  
  /// Carga el tema guardado desde SharedPreferences
  Future<void> _loadThemeFromPreferences() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedThemeIndex = prefs.getInt(_themeKey);
      
      if (savedThemeIndex != null) {
        _themeMode = ThemeMode.values[savedThemeIndex];
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error loading theme from preferences: $e');
      // Si hay error, mantener el tema por defecto (sistema)
    }
  }
  
  /// Guarda el tema actual en SharedPreferences
  Future<void> _saveThemeToPreferences() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_themeKey, _themeMode.index);
    } catch (e) {
      debugPrint('Error saving theme to preferences: $e');
    }
  }
  
  /// Obtiene el nombre del tema actual para mostrar en la UI
  String get themeModeName {
    switch (_themeMode) {
      case ThemeMode.light:
        return 'Claro';
      case ThemeMode.dark:
        return 'Oscuro';
      case ThemeMode.system:
        return 'Sistema';
    }
  }
  
  /// Obtiene el ícono correspondiente al tema actual
  IconData get themeModeIcon {
    switch (_themeMode) {
      case ThemeMode.light:
        return Icons.light_mode;
      case ThemeMode.dark:
        return Icons.dark_mode;
      case ThemeMode.system:
        return Icons.brightness_auto;
    }
  }
}