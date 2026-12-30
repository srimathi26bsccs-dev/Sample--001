import 'package:flutter/material.dart';

class AppTheme {
  // Warm, nostalgic, high-contrast palette designed for elderly comfort
  static const Color primaryAmber = Color(0xFFB45309); // Deep warm amber
  static const Color primaryLight = Color(0xFFF59E0B);
  static const Color secondaryTeal = Color(0xFF0F766E);
  static const Color warmCream = Color(0xFFFFFBF5);
  static const Color softSurface = Color(0xFFFFF3E4);
  static const Color darkBg = Color(0xFF1A1614);
  static const Color darkCard = Color(0xFF28221E);
  static const Color accentRose = Color(0xFFBE123C);
  static const Color textDark = Color(0xFF1F1610);
  static const Color textMuted = Color(0xFF5C4B3E);

  static ThemeData light({bool highContrast = false}) {
    final base = ColorScheme.fromSeed(
      seedColor: primaryAmber,
      brightness: Brightness.light,
      surface: highContrast ? Colors.white : warmCream,
      primary: highContrast ? const Color(0xFF7C2D12) : primaryAmber,
      secondary: highContrast ? const Color(0xFF115E59) : secondaryTeal,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: base,
      scaffoldBackgroundColor: highContrast ? Colors.white : warmCream,
      appBarTheme: AppBarTheme(
        backgroundColor: highContrast ? Colors.white : warmCream,
        foregroundColor: textDark,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: const TextStyle(
          color: textDark,
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
      ),
      cardTheme: CardThemeData(
        color: highContrast ? Colors.white : Colors.white,
        elevation: highContrast ? 0 : 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: highContrast ? textDark : const Color(0xFFEADBC8),
            width: highContrast ? 2 : 1,
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: base.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 56),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: base.primary,
          minimumSize: const Size(48, 52),
          side: BorderSide(color: base.primary, width: 2),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: highContrast ? Colors.white : softSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: base.primary.withAlpha(80)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: highContrast ? textDark : const Color(0xFFE2CEB5)),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: highContrast ? Colors.white : const Color(0xFFFFF5E8),
        indicatorColor: base.primary.withAlpha(45),
        height: 76,
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }

  static ThemeData dark({bool highContrast = false}) {
    final base = ColorScheme.fromSeed(
      seedColor: primaryLight,
      brightness: Brightness.dark,
      surface: highContrast ? Colors.black : darkBg,
      primary: const Color(0xFFFBBF24),
      secondary: const Color(0xFF2DD4BF),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: base,
      scaffoldBackgroundColor: highContrast ? Colors.black : darkBg,
      appBarTheme: AppBarTheme(
        backgroundColor: highContrast ? Colors.black : darkBg,
        foregroundColor: Colors.white,
        elevation: 0,
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
      ),
      cardTheme: CardThemeData(
        color: highContrast ? const Color(0xFF121212) : darkCard,
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: highContrast ? Colors.white : const Color(0xFF423730),
            width: highContrast ? 1.5 : 1,
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: base.primary,
          foregroundColor: Colors.black,
          minimumSize: const Size(double.infinity, 56),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: highContrast ? Colors.black : const Color(0xFF241E1A),
        indicatorColor: base.primary.withAlpha(60),
        height: 76,
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
