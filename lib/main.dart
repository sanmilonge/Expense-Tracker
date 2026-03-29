import 'package:expense_tracker/themes/dark_theme.dart';
import 'package:expense_tracker/themes/light_theme.dart';
import 'package:expense_tracker/widgets/expense.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MaterialApp(
      darkTheme: darkBuildTheme(),
      themeMode: ThemeMode.system,
      theme: buildTheme(),
      home: Expenses(),
    ),
  );
}
