import 'package:flutter/material.dart';
import 'package:todo/firebase_function.dart';
import 'package:todo/task_tab/task-model.dart';

class TasksProvider with ChangeNotifier{
List<TaskModel>tasks=[];
DateTime selectedDate=DateTime.now();
Future<void>getAllTasks(String userId)async{
  List<TaskModel>getAll=
  await FirebaseFunction.getAllTasksFromFirestore(userId);
  tasks = getAll.where((task )=>
  task.date.day == selectedDate.day &&
      task.date.month == selectedDate.month &&
      task.date.year == selectedDate.year
  ).toList();
  notifyListeners();
}
void changeSelectDate (DateTime date){
  selectedDate=date;
  notifyListeners();
}
}