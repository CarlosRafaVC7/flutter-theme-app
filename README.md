# Flutter Temas Simple 🎨

Aplicación Flutter sencilla que demuestra temas claro y oscuro usando ThemeData, ThemeExtension y Theme.of(context).copyWith().

## 🌟 Características

- ✅ **Login Simple**: Usuario "carlos", contraseña "carlos"
- ✅ **Temas Claro y Oscuro**: ThemeData básico
- ✅ **ThemeExtension**: Extensión personalizada simple
- ✅ **Tema Local**: ConfigPage usa Theme.of(context).copyWith()
- ✅ **Switch en HomePage**: Cambiar tema dinámicamente
- ✅ **Provider**: Persistencia con SharedPreferences

## 📱 Pantallas

### 1. **Login** (`auth_screen.dart`)
- Campos: Usuario y Contraseña
- Validación: carlos/carlos
- Botón de login simple

### 2. **HomePage** (`home_page.dart`)
- **Switch para cambiar tema**
- Card con tema actual
- Ejemplos de botones
- Botón para ir a Config

### 3. **ConfigPage** (`config_page.dart`)
- **Tema local con `Theme.of(context).copyWith()`**
- AppBar naranja
- Cards con fondo naranja claro
- Switch de ejemplo

## 📁 Estructura Simple
```
lib/
├── main.dart                 # App con Provider y rutas
├── providers/
│   └── theme_provider.dart   # Cambio de tema + persistencia
├── themes/
│   ├── theme.dart           # Colores básicos + ThemeExtension
│   └── app_theme.dart       # ThemeData claro y oscuro
└── screens/
    ├── auth_screen.dart     # Login carlos/carlos
    ├── home_page.dart       # Switch de tema
    └── config_page.dart     # Tema local con copyWith()
```

## 🎯 Código Clave

**Tema Global (main.dart):**
```dart
MaterialApp(
  theme: AppTheme.lightTheme,
  darkTheme: AppTheme.darkTheme,
  themeMode: themeProvider.themeMode,
)
```

**Tema Local (config_page.dart):**
```dart
final localTheme = baseTheme.copyWith(
  appBarTheme: baseTheme.appBarTheme.copyWith(
    backgroundColor: Colors.orange,
  ),
);
return Theme(data: localTheme, child: Scaffold(...));
```

**Switch (home_page.dart):**
```dart
Switch(
  value: theme.brightness == Brightness.dark,
  onChanged: (value) => themeProvider.toggleTheme(),
)
```

##  Uso

1. `flutter pub get`
2. `flutter run`
3. Login: carlos/carlos
4. Usar switch para cambiar tema
5. Ir a configuración para ver tema local

## ✅ Lo que implementa

- [x] **theme.dart**: Colores y ThemeExtension básica
- [x] **app_theme.dart**: ThemeData claro y oscuro  
- [x] **Login simple**: carlos/carlos
- [x] **HomePage**: Switch para alternar tema
- [x] **ConfigPage**: Theme.of(context).copyWith() 
- [x] **Provider**: Persistencia de tema
- [x] **ThemeExtension**: Investigación implementada

---
**¡Simple y directo como pediste! 😊**
