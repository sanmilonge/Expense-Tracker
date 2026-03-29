import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

var kColorScheme = ColorScheme.fromSeed(seedColor: Colors.blue);

ThemeData buildTheme() {
  return ThemeData().copyWith(
    colorScheme: kColorScheme,
    scaffoldBackgroundColor: kColorScheme.primaryContainer,
    appBarTheme: AppBarTheme().copyWith(
      backgroundColor: kColorScheme.onPrimaryContainer,
      foregroundColor: kColorScheme.primaryContainer,
    ),
    cardTheme: CardThemeData().copyWith(color: kColorScheme.onSecondary),
    floatingActionButtonTheme: FloatingActionButtonThemeData().copyWith(
      backgroundColor: kColorScheme.onPrimaryContainer,
      foregroundColor: kColorScheme.primaryContainer,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: kColorScheme.primaryContainer,
        textStyle: GoogleFonts.anticSlab(fontWeight: FontWeight.bold),
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: kColorScheme.onSecondary,
    ),
    textTheme: ThemeData().textTheme.copyWith(
      titleLarge: GoogleFonts.anta(
        fontSize: 25,
        fontWeight: FontWeight.bold,
        color: kColorScheme.onSecondaryContainer,
      ),
      labelLarge: GoogleFonts.anticSlab(
        color: kColorScheme.onSecondaryContainer,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
      labelSmall: GoogleFonts.anticSlab(
        color: kColorScheme.onSecondaryContainer,
        fontSize: 12,
      ),
      displayMedium: GoogleFonts.antic(
        fontSize: 15,
        fontWeight: FontWeight.bold,
        color: kColorScheme.onSecondaryContainer,
      ),
      labelMedium: GoogleFonts.anticSlab(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: kColorScheme.onSecondaryContainer,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      labelStyle: GoogleFonts.anticSlab(
        color: kColorScheme.onSecondaryContainer,
        fontWeight: FontWeight.bold,
      ),
      hintStyle: GoogleFonts.anticSlab(
        color: kColorScheme.onSecondaryContainer,
      ),
    ),
  );
}
