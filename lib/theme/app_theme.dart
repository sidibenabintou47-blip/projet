import 'package:flutter/material.dart';

class AppTheme {
  // Couleurs principales
  static const Color bleuPrincipal = Color(0xFF203D80);
  static const Color fond = Color(0xFFF7F9FC);

  // Couleurs des cartes
  static const Color bleuClair = Color(0xFFDCEAFF);
  static const Color vertClair = Color(0xFFD7F5ED);
  static const Color orangeClair = Color(0xFFFFE8C9);
  static const Color violetClair = Color(0xFFEBDDFA);
  static const Color roseClair = Color(0xFFFFDDE4);

  // Couleur du texte
  static const Color textePrincipal = Color(0xFF1C1C1C);

  // Thème général de l'application
  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,

      scaffoldBackgroundColor: fond,

      colorScheme: ColorScheme.fromSeed(
        seedColor: bleuPrincipal,
        primary: bleuPrincipal,
        surface: Colors.white,
      ),

      // Apparence des AppBar
      appBarTheme: const AppBarTheme(
        backgroundColor: bleuPrincipal,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),

      // Apparence des cartes
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),

      // Apparence des textes
      textTheme: const TextTheme(
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: textePrincipal,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: textePrincipal,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: textePrincipal,
        ),
      ),

      // Barre de navigation
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: bleuClair,
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(fontSize: 12),
        ),
      ),
    );
  }
}