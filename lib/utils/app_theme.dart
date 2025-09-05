// lib/utils/app_theme.dart
import 'package:flutter/material.dart';

class AppTheme {
  static final Color primaryColor = Colors.green.shade700;
  static final Color accentColor = Colors.red.shade700;

  static ThemeData get theme {
    return ThemeData(
      primarySwatch: Colors.green,
      scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      
      // Usamos ColorScheme para definir as cores primárias e secundárias (accent)
      colorScheme: ColorScheme.fromSwatch(
        primarySwatch: Colors.green,
        accentColor: accentColor,
        brightness: Brightness.light,
      ),

      // Tema para a AppBar
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF1B5E20), // Um verde mais escuro e clássico
        foregroundColor: Colors.white,
        elevation: 4,
        titleTextStyle: TextStyle(
          fontFamily: 'Georgia',
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),

      // Tema para ElevatedButton
      // Note que aqui a classe é ElevatedButtonThemeData
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accentColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),

      // O tema para Card usa a classe CardThemeData.
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
      ),

      // Adicionando um tema para os campos de texto para consistência
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: primaryColor, width: 2.0),
        ),
      ),
    );
  }
}