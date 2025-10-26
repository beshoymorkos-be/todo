import 'package:flutter/material.dart';
import 'package:flutter_datetime_format/flutter_datetime_format.dart';
import 'package:provider/provider.dart';
import 'package:todo/app_theme.dart';
import 'package:todo/auth/user_provider.dart';
import 'package:todo/firebase_function.dart';
import 'package:todo/task_tab/task-model.dart';
import 'package:todo/tasks_provider.dart';
import '../settings_tab/settings_provider.dart';
import 'defult_text.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class AddText extends StatefulWidget {


  @override
  State<AddText> createState() => _AddTextState();
}
String formattedDate1 = FLDateTime.formatCustom(DateTime.now(),'DD/MM/YYYY');

class _AddTextState extends State<AddText> {
  DateTime? selectedDate;
  TextEditingController titleController =TextEditingController();
  TextEditingController disController =TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    SettingsProvider settingsProvider=Provider.of<SettingsProvider>(context);
    bool isDark=settingsProvider.isDarkMode;
    return Form(
      key: _formKey,
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isDark?AppTheme.bottomNav:AppTheme.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(children: [
          Text(AppLocalizations.of(context)!.addnewtask,style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 20),),
          DefultText(maxLines:1 ,
            controller:titleController ,
            hintext: AppLocalizations.of(context)!.enterthetitle,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter some text';
            }
            return null;
          },),
          DefultText(
            maxLines:5 ,
            controller:disController ,
            hintext: AppLocalizations.of(context)!.enterthedis,
            validator: (value) {
            if (value == null || value.trim().isEmpty) {
                  return 'Please enter some text';
                        }
                       return null;
                    } ,
          ),
          SizedBox(height: 20,),
          InkWell(child: Text(
              selectedDate==null?
              formattedDate1:FLDateTime.formatCustom(selectedDate!,'DD/MM/YYYY'),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Colors.black),),onTap: () {
                    pickDate();},),
          SizedBox(height: 20,),
          ElevatedButton(onPressed: () {
            if (_formKey.currentState!.validate()) {
                        addTask();


          }
          },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary,
                foregroundColor: AppTheme.white,
              ),
              child: Text(AppLocalizations.of(context)!.sumbet,style: TextStyle(
          fontSize: 24,color: Colors.white),))

        ],),
      ),
    );
  }
  void pickDate()async{
    DateTime?picked=await showDatePicker(initialDate: selectedDate,
        context: context, firstDate:DateTime.now() ,
        lastDate: DateTime(2025, 8, 20));
    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }

  }
  void addTask(){
    final userId= Provider.of<UserProvider>(context,listen: false).currentUser!.id;
    if (selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please select a date')),
      );
      return;
    }

    FirebaseFunction.addTasksFirestore(TaskModel(title: titleController.text,
    discrebtion: disController.text,
    date: selectedDate!
),
        userId
).then((_){Navigator.of(context).pop();
  Provider.of<TasksProvider>(context,listen: false).getAllTasks(userId);
Fluttertoast.showToast(
    msg: 'The task has been added successfully.',
    toastLength: Toast.LENGTH_LONG,
    gravity: ToastGravity.CENTER,
    timeInSecForIosWeb: 5,
    backgroundColor: Colors.green,
    textColor: Colors.white,
    fontSize: 16.0
);
    print('add Task');}
).catchError(

        (_){
          Fluttertoast.showToast(
              msg: 'Error',
              toastLength: Toast.LENGTH_LONG,
              gravity: ToastGravity.CENTER,
              timeInSecForIosWeb: 5,
              backgroundColor: Colors.green,
              textColor: Colors.white,
              fontSize: 16.0
          );
          print('Error');
        }

        );

  }
}
