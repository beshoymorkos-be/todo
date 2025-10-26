import 'package:flutter/material.dart';
import 'package:todo/settings_tab/settings.dart';
import 'package:todo/task_tab/add_text.dart';
import 'package:todo/task_tab/task.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = 'Home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentindex = 0;

  List<Widget> tabs = [
    TaskTab(),
    SettingsTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: tabs[currentindex],
        bottomNavigationBar: Theme(
            data:Theme.of(context),
            child: BottomAppBar(
              shape: CircularNotchedRectangle(),
              notchMargin: 10,
              clipBehavior: Clip.antiAliasWithSaveLayer,
              padding: EdgeInsets.zero,
              child: BottomNavigationBar(
                  currentIndex: currentindex,
                  onTap: (index) {
                    setState(() {});
                    currentindex = index;
                  },
                  items: [
                    BottomNavigationBarItem(
                        icon: Icon(Icons.list)
                        , label: 'list'),
                    BottomNavigationBarItem(
                        icon: Icon(Icons.settings_outlined)
                        , label: 'Settings')
                  ]
              ),
            ),

        ),
      floatingActionButton: FloatingActionButton(
          child: Icon(Icons.add
      ,size: 40,),
          onPressed: (){
showModalBottomSheet(context: context, builder: (context) => AddText(),);
          }),
    floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked
    );
  }
}
