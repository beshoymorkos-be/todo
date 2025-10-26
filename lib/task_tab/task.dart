
import 'package:calendar_timeline/calendar_timeline.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/app_theme.dart';
import 'package:todo/auth/user_provider.dart';
import 'package:todo/task_tab/task_scrren.dart';
import 'package:todo/tasks_provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../settings_tab/settings_provider.dart';
class TaskTab extends StatefulWidget {
  static const String routName='Task';

  @override
  State<TaskTab> createState() => _TaskTabState();
}

class _TaskTabState extends State<TaskTab> {
  bool shouldGetTasks = true;

  @override
  Widget build(BuildContext context) {
    TasksProvider tasksProvider = Provider.of<TasksProvider>(context);
    final userProvider = Provider.of<UserProvider>(context);
    SettingsProvider settingsProvider=Provider.of<SettingsProvider>(context);
    bool isDark=settingsProvider.isDarkMode;

    if (userProvider.currentUser == null) {
      // المستخدم مش جاهز لسه
      return Center(child: CircularProgressIndicator());
    }

    final userId = userProvider.currentUser!.id;

    if (shouldGetTasks) {
      tasksProvider.getAllTasks(userId);
      shouldGetTasks = false;
    }

    return SafeArea(
      top: false,
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: double.infinity,
                height: MediaQuery
                    .of(context)
                    .size
                    .height * 0.2,
                color: AppTheme.primary,
              ),
              PositionedDirectional(
               start: 30,top: 60,
                child: Text(
                  AppLocalizations.of(context)!.todolist,
                  style: Theme
                      .of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontSize: 24,),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  top: MediaQuery
                      .of(context)
                      .size
                      .height * 0.12,
                ),
                child:Directionality(
                  textDirection: Localizations.localeOf(context).languageCode == 'ar'
                      ? TextDirection.rtl
                      : TextDirection.ltr,
                  child: CalendarTimeline(
                    initialDate: tasksProvider.selectedDate,
                    firstDate: DateTime(2024, 6, 19),
                    lastDate: DateTime(2025, 8, 20),
                    onDateSelected: (selectedDate) {
                      tasksProvider.changeSelectDate(selectedDate);
                      tasksProvider.getAllTasks(userId);
                    },
                    leftMargin: 20,
                    monthColor: AppTheme.primary,
                    dayColor: isDark ? AppTheme.white : AppTheme.backgroundDark,
                    activeDayColor: isDark ? AppTheme.backgroundDark : AppTheme.white,
                    activeBackgroundDayColor: AppTheme.primary,
                    dotColor: Colors.yellow,
                  ),
                ),

              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemBuilder: (context, index) =>
                  TaskScrren(tasksProvider.tasks[index]),
              itemCount: tasksProvider.tasks.length,
            ),
          ),
        ],
      ),
    );
  }
}