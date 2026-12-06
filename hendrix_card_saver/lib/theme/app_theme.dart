import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static const Color hendrixOrange = Colors.orange; //hendrix collors
  static const Color black = Colors.black87;
  static const Color white = Colors.white;

  static ThemeData get cardsaverTheme {
    return ThemeData(
      colorSchemeSeed: hendrixOrange,
      scaffoldBackgroundColor: white,
      appBarTheme: const AppBarTheme(
        backgroundColor: black,
        foregroundColor: white,
      ),
    );
  }
}
