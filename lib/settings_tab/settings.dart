import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/app_theme.dart';
import 'package:todo/firebase_function.dart';
import 'package:todo/settings_tab/settings_provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../auth/login.dart';

class SettingsTab extends StatelessWidget {
  static const routeName='Settings';
  @override
  Widget build(BuildContext context) {
    SettingsProvider settingsProvider=Provider.of<SettingsProvider>(context);
    bool isDark=settingsProvider.isDarkMode;
    return Container(
     // padding: EdgeInsets.only(top: 100)+EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                color: AppTheme.primary,
                height: MediaQuery.of(context).size.height * 0.2,
              ),
              Padding(padding: const EdgeInsets.all(30) + EdgeInsets.only(top: 40),
                child: Text(AppLocalizations.of(context)!.todolist,style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontSize: 24),),),
            ],
          ),
          SizedBox(height: 30,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(AppLocalizations.of(context)!.logout,style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 20),),
                IconButton(onPressed: (){FirebaseFunction.logOut();
                  Navigator.of(context).pushReplacementNamed(Login.routeName);
                  }, icon: Icon(Icons.login_outlined)),
              ],
            ),
          ),
          SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(AppLocalizations.of(context)!.modedark,style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 20),),
                Switch(value: settingsProvider.themeMode==ThemeMode.dark,
                    onChanged: (isDark)=>settingsProvider.changeTheme(
                        isDark?ThemeMode.dark:
                        ThemeMode.light)

                )
              ],),
          ),
        SizedBox(height: 20,),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
                Text(AppLocalizations.of(context)!.language,style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 16),),
            SizedBox(height: 10,),
            Container(
              decoration: BoxDecoration(
                color:isDark?AppTheme.bottomNav:AppTheme.white ,
                border: Border.all(color: Colors.blueAccent),
              ),
               padding: EdgeInsets.symmetric(horizontal: 12),
               child:  DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            dropdownColor: isDark?AppTheme.bottomNav:AppTheme.white ,
            borderRadius: BorderRadius.circular(15),
            value: settingsProvider.language,
            style: Theme.of(context).textTheme.titleSmall,
            isExpanded: true,
            underline: SizedBox(),
            items:[
            DropdownMenuItem(value: 'en',
                child: Text('English')),
            DropdownMenuItem(value: 'ar',
                child:Text('العربية') )
          ] ,
              onChanged: (SelectLnguge){
            if(SelectLnguge==null)return;
            settingsProvider.changeLanguage(SelectLnguge);
          },

          ),
                ),
            )
          ],
                ),
        ),

        ],
      ),
    );
  }
}
