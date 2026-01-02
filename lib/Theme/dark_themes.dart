
import 'package:flutter/material.dart';

ThemeData darkMode = ThemeData(
colorScheme: ColorScheme.fromSeed(
  seedColor: Color(0xFF121212),).copyWith(
/* brightness: Brightness.dark, */
  primary: const Color(0xFF1C71BB),               // All black theme
  onPrimary: const Color.fromARGB(255, 255, 255, 255),       // Soft amber text/icons
  secondary: Color(0xFF00EEFF),        // For buttons, icons
  onSecondary: Colors.black,
  tertiary: Color(0xFF121212),       // Classic dark background
  onTertiary: Colors.white,          // Main text
  surface: Color(0xFF021D38),          // Cards, sheets
  onSurface: const Color.fromARGB(255, 255, 255, 255),           // Text on surfaces
  error: Colors.red[400]!,
  onError: Colors.black,
  inversePrimary: Colors.grey[800]!,



)
  
  
  

);