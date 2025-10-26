
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/app_theme.dart';
import 'package:todo/auth/login.dart';
import 'package:todo/auth/regrister.dart';
import 'package:todo/auth/user_provider.dart';
import 'package:todo/home_screen.dart';
import 'package:todo/m_g.dart';
import 'package:todo/settings_tab/settings.dart';
import 'package:todo/settings_tab/settings_provider.dart';
import 'package:todo/task_tab/task.dart';
import 'package:todo/tasks_provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import 'edit_task.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp
    (

     MultiProvider(providers:[

         ChangeNotifierProvider(
         create: (_) => UserProvider()
         ),
         ChangeNotifierProvider(
         create: (_) => TasksProvider(),
         ),
         ChangeNotifierProvider(
           create: (_) => SettingsProvider())
     ] ,child: Todo(),
  )
  );
}
class Todo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
SettingsProvider settingsProvider=Provider.of<SettingsProvider>(context);
    return MaterialApp(debugShowCheckedModeBanner: false,
      routes: {

        HomeScreen.routeName: (context) => HomeScreen(),
        TaskTab.routName:(context)=> TaskTab(),
        SettingsTab.routeName:(context)=>SettingsTab(),
        Regrister.routeName:(context)=>Regrister(),
        Login.routeName:(context)=>Login(),
        EditTask.routeName:(context)=>EditTask()

      },

      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode:settingsProvider.themeMode,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale:Locale( Provider.of<SettingsProvider>(context).language) ,
        );
  }
}
