import 'package:flutter/material.dart';

class HatifyTheme {
  static const gold = Color(0xFFD4AF37);
  static const bg = Color(0xFF0B0D10);
  static const surface = Color(0xFF15181D);
  static ThemeData dark() => ThemeData(useMaterial3: true, brightness: Brightness.dark, scaffoldBackgroundColor: bg, colorScheme: ColorScheme.fromSeed(seedColor: gold, brightness: Brightness.dark, surface: surface), appBarTheme: const AppBarTheme(backgroundColor: bg, foregroundColor: Colors.white, centerTitle: true), inputDecorationTheme: InputDecorationTheme(filled: true, fillColor: surface, border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(14)), borderSide: BorderSide.none), focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(14)), borderSide: BorderSide(color: gold)), labelStyle: TextStyle(color: Colors.white70)), cardTheme: const CardThemeData(color: surface, elevation: 0, margin: EdgeInsets.zero), elevatedButtonTheme: ElevatedButtonThemeData(style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(gold), foregroundColor: WidgetStatePropertyAll(Colors.black), shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(14))),), padding: WidgetStatePropertyAll(EdgeInsets.symmetric(vertical: 15, horizontal: 20))));
}
