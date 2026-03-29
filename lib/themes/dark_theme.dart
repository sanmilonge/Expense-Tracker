import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

var kDarkModeColorScheme = ColorScheme.fromSeed(
  seedColor: Colors.indigo,
  brightness: Brightness.dark,
);

ThemeData darkBuildTheme() {
  return ThemeData().copyWith(
    colorScheme: kDarkModeColorScheme,
    scaffoldBackgroundColor: kDarkModeColorScheme.onSecondary,
    appBarTheme: AppBarTheme().copyWith(
      backgroundColor: kDarkModeColorScheme.primary,
      foregroundColor: kDarkModeColorScheme.primaryContainer,
    ),
    cardTheme: CardThemeData().copyWith(
      color: kDarkModeColorScheme.primaryContainer,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData().copyWith(
      backgroundColor: kDarkModeColorScheme.onPrimaryContainer,
      foregroundColor: kDarkModeColorScheme.primaryContainer,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: kDarkModeColorScheme.secondaryContainer,
        textStyle: GoogleFonts.anticSlab(fontWeight: FontWeight.bold),
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: kDarkModeColorScheme.primaryContainer,
    ),
    textTheme: ThemeData().textTheme.copyWith(
      titleLarge: GoogleFonts.anta(
        fontSize: 25,
        fontWeight: FontWeight.bold,
        color: kDarkModeColorScheme.onSecondaryContainer,
      ),
      labelLarge: GoogleFonts.anticSlab(
        color: kDarkModeColorScheme.onSecondaryContainer,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
      labelSmall: GoogleFonts.anticSlab(
        color: kDarkModeColorScheme.onSecondaryContainer,
        fontSize: 12,
      ),
      displayMedium: GoogleFonts.antic(
        fontSize: 15,
        fontWeight: FontWeight.bold,
        color: kDarkModeColorScheme.onSecondaryContainer,
      ),
      labelMedium: GoogleFonts.anticSlab(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: kDarkModeColorScheme.onSecondaryContainer,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      labelStyle: GoogleFonts.anticSlab(
        color: kDarkModeColorScheme.onSecondaryContainer,
        fontWeight: FontWeight.bold,
      ),
      hintStyle: GoogleFonts.anticSlab(
        color: kDarkModeColorScheme.onSecondaryContainer,
      ),
    ),
  );
}
