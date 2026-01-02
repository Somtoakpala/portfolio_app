
import 'package:flutter/material.dart';
import 'package:portfolio_app/Theme/dark_themes.dart';
import 'package:portfolio_app/Theme/light_themes.dart';


class ThemeProvider with ChangeNotifier{
ThemeData _themeData = darkMode;

ThemeData get themeData => _themeData;
bool get isDarkMode => _themeData == darkMode;

set themeData(ThemeData themeData){
_themeData = themeData; 
notifyListeners();

}

  void toggleTheme() {
    _themeData = _themeData == lightMode ? darkMode : lightMode;
    notifyListeners();
  }

}