import 'package:flutter/material.dart';

class ThemeProvider with ChangeNotifier {
ThemeMode _themeMode = ThemeMode.system;

ThemeMode get themeMode => _themeMode;

ThemeData get lightTheme => ThemeData(
useMaterial3: true,
brightness: Brightness.light,
primaryColor: Colors.teal,
colorScheme: const ColorScheme.light(
primary: Colors.teal,
secondary: Colors.blueGrey,
background: Color(0xFFF5F5F5),
surface: Colors.white,
),
appBarTheme: const AppBarTheme(
backgroundColor: Colors.teal,
foregroundColor: Colors.white,
),
);

ThemeData get darkTheme => ThemeData(
useMaterial3: true,
brightness: Brightness.dark,
primaryColor: Colors.teal,
colorScheme: const ColorScheme.dark(
primary: Colors.teal,
secondary: Colors.blueGrey,
background: Color(0xFF121212),
surface: Color(0xFF1E1E1E),
),
appBarTheme: const AppBarTheme(
backgroundColor: Colors.teal,
foregroundColor: Colors.white,
),
);

ThemeData get currentTheme {
if (_themeMode == ThemeMode.dark) return darkTheme;
if (_themeMode == ThemeMode.light) return lightTheme;

// System mode
final brightness = WidgetsBinding.instance.platformDispatcher.platformBrightness;
return brightness == Brightness.dark ? darkTheme : lightTheme;
}

bool get isDarkMode {
if (_themeMode == ThemeMode.system) {
final brightness = WidgetsBinding.instance.platformDispatcher.platformBrightness;
return brightness == Brightness.dark;
}
return _themeMode == ThemeMode.dark;
}

void setTheme(ThemeMode mode) {
_themeMode = mode;
notifyListeners();
}

void toggleTheme() {
_themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
notifyListeners();
}
}
