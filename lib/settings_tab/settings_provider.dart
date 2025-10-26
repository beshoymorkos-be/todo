import 'package:flutter/material.dart';
class SettingsProvider with ChangeNotifier{
  ThemeMode themeMode=ThemeMode.light;
  bool get isDarkMode => themeMode == ThemeMode.dark;
  void changeTheme(ThemeMode selectedMode){
    themeMode=selectedMode;
    notifyListeners();
  }
  String language='en';
  void changeLanguage(String lang){
    language=lang;
    notifyListeners();
  }
}