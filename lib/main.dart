import 'package:flutter/material.dart';
import 'package:todo/app_theme.dart';
import 'package:todo/home_screen.dart';
import 'package:todo/settings_tab/settings.dart';
import 'package:todo/task_tab/task.dart';

void main() {
  runApp(Todo());
}
class Todo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false,
      routes: {
        HomeScreen.routeName: (context) => HomeScreen(),
        TaskTab.routName:(context)=> TaskTab(),
        SettingsTab.routeName:(context)=>SettingsTab()

      },
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.light,
        );
  }
}
