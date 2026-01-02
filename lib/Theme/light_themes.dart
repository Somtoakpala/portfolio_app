
import 'package:flutter/material.dart';

ThemeData lightMode = ThemeData(
colorScheme: ColorScheme.fromSeed(
  seedColor: Color.fromARGB(255, 255, 255, 255)).copyWith(
 brightness: Brightness.light,
  primary: Color(0xFF1C71BB),         // Rich Blue for buttons, app bars
  onPrimary: const Color.fromARGB(255, 255, 255, 255),             // Black text on amber background
  secondary: Color(0xFF00EEFF),        // For accents like icons, buttons
  onSecondary: Colors.white,           // Text/icon color on secondary
         // Warm ivory background
          // Main text
  surface: Color(0xFFD7E4F5),              // Cards, sheets
  onSurface: Color(0xFF000000),           // Text on surfaces
  error: Colors.red[700]!,
  onError: Colors.white,
  inversePrimary: const Color.fromARGB(255, 0, 0, 0),




)
  
  
  

);