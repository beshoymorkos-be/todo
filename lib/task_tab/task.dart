
import 'package:calendar_timeline/calendar_timeline.dart';
import 'package:flutter/material.dart';
import 'package:todo/task_tab/task_scrren.dart';
class TaskTab extends StatefulWidget {
  static const String routName='Task';

  @override
  State<TaskTab> createState() => _TaskTabState();
}

class _TaskTabState extends State<TaskTab> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(children: [
        CalendarTimeline(
          initialDate: DateTime.now(),
          firstDate: DateTime(2024, 6, 19),
          lastDate: DateTime(2025, 8, 20),
          onDateSelected: (date) => print(date),
          leftMargin: 20,
          monthColor: Colors.blueGrey,
          dayColor: Colors.black,
          activeDayColor: Colors.white,
          activeBackgroundDayColor: Colors.redAccent[100],
      
          selectableDayPredicate: (date) => date.day != 23,
          locale: 'en_ISO',
        ),
        Expanded(
          child: ListView.builder(itemBuilder: (context, index) => TaskScrren(),
          itemCount: 10,),
        )
      ],),
    );
  }
}
