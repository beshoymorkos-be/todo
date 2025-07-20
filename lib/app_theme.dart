import 'dart:ui';
import 'package:flutter/material.dart';
class AppTheme{
  static  Color primary=Color(0xFF5D9CEC);
  static  Color backgroundLight=Color(0xFFDFECDB);
  static  Color backgroundDark=Color(0xFF200E32);
  static  Color white=Color(0xFFFFFFFF);
  static  Color grey=Color(0xFFC8C9CB);
  static  Color green=Color(0xFF61E757);
  static ThemeData lightTheme=ThemeData(
    scaffoldBackgroundColor: AppTheme.backgroundLight,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      backgroundColor: white,
      selectedItemColor: primary,
      unselectedItemColor: grey,
      showSelectedLabels:false
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: primary,
      foregroundColor: white,
        shape: CircleBorder(side: BorderSide(width: 4,color: white))
    ),
      textTheme: TextTheme(
        titleMedium:TextStyle(
          fontSize: 18,fontWeight: FontWeight.bold,
          color: primary
        ) ,
          titleSmall:TextStyle(
              fontSize: 15,fontWeight: FontWeight.w400,
              color: backgroundDark
      )
      )
  );

}