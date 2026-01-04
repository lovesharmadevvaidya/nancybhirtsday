import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rank_rusher/src/core/utils/app_colors.dart';

class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light; // ❗ system hata diya

  ThemeMode get themeMode => _themeMode;

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  void toggleTheme() {
    _themeMode = isDarkMode ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }

  // ================= LIGHT THEME =================
  ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,

      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryLight,
        brightness: Brightness.light,
      ),

      scaffoldBackgroundColor: AppColors.backgroundLight,
      cardColor: AppColors.cardLight,

      textTheme: GoogleFonts.poppinsTextTheme(
        ThemeData.light().textTheme,
      ),
    );
  }

  // ================= DARK THEME =================
  ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,

      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryDark,
        brightness: Brightness.dark,
      ),

      scaffoldBackgroundColor: AppColors.backgroundDark,
      cardColor: AppColors.cardDark,

      textTheme: GoogleFonts.poppinsTextTheme(
        ThemeData.dark().textTheme,
      ),
    );
  }
}
