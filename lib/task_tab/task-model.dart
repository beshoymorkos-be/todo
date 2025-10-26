
import 'package:cloud_firestore/cloud_firestore.dart';

class TaskModel {
  String id;
  String title;
  String discrebtion;
  DateTime date;
  bool isDone;

  TaskModel(
      {this.id='',
        required this.title,
        required this.discrebtion,
        required this.date,
        this.isDone=false});
TaskModel.fromjson(Map<String,dynamic>json):
      this(
      id: json['id'],
      title: json['title'],
      discrebtion: json['discrebtion'],
      date: (json['date']as Timestamp).toDate(),
      isDone: json['isDone'],
    );
Map<String,dynamic>toJson()=>{
  'id':id,
  'title':title,
  'discrebtion':discrebtion,
  'date':Timestamp.fromDate(date),
  'isDone':isDone,
};
}

