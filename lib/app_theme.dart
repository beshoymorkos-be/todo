import 'dart:ui';
import 'package:flutter/material.dart';
class AppTheme{
  static  Color primary=Color(0xFF5D9CEC);
  static  Color backgroundLight=Color(0xFFDFECDB);
  static  Color backgroundDark=Color(0xFF200E32);
  static  Color white=Color(0xFFFFFFFF);
  static  Color grey=Color(0xFFC8C9CB);
  static  Color green=Color(0xFF61E757);
  static  Color bottomNav=Color(0xFF3E4A59);
  static  Color darkText=Color(0xFF060E1E);
  static ThemeData darkTheme=ThemeData(
    appBarTheme: AppBarTheme(backgroundColor: Colors.transparent,
    centerTitle: true),
    scaffoldBackgroundColor: AppTheme.darkText,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      backgroundColor: bottomNav,
      selectedItemColor: primary,
      unselectedItemColor: grey,
      showSelectedLabels:false
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: primary,
      foregroundColor: white,
        shape: CircleBorder(side: BorderSide(width: 4,color: bottomNav))
    ),
      textTheme: TextTheme(
        titleMedium:TextStyle(
          fontSize: 18,fontWeight: FontWeight.bold,
          color: darkText
        ) ,
          titleSmall:TextStyle(
              fontSize: 15,fontWeight: FontWeight.w400,
              color: white
      )
      ),
    iconButtonTheme: IconButtonThemeData(
      style: ButtonStyle(
        iconSize: MaterialStateProperty.all(28),
        iconColor: MaterialStateProperty.all(white),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(backgroundColor:  MaterialStateProperty.all(primary),
      )
    ),

  );
  static ThemeData lightTheme=ThemeData(
      appBarTheme: AppBarTheme(backgroundColor: Colors.transparent,
          centerTitle: true),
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
              color: white
          ) ,
          titleSmall:TextStyle(
              fontSize: 15,fontWeight: FontWeight.w400,
              color: backgroundDark
          )
      ),
    iconButtonTheme: IconButtonThemeData(
      style: ButtonStyle(
        iconSize: MaterialStateProperty.all(28),
        iconColor: MaterialStateProperty.all(backgroundDark),
      ),
    ),
    dropdownMenuTheme: DropdownMenuThemeData(
      menuStyle: MenuStyle(backgroundColor: MaterialStateProperty.all(white),)
    )
  );

}