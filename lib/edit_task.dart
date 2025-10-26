import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_datetime_format/flutter_datetime_format.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:todo/app_theme.dart';
import 'package:todo/firebase_function.dart';
import 'package:todo/settings_tab/settings_provider.dart';
import 'package:todo/task_tab/defult_text.dart';
import 'package:todo/task_tab/task-model.dart';
import 'package:todo/tasks_provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class EditTask extends StatefulWidget {
  static const String routeName = 'edit';


  @override
  State<EditTask> createState() => _EditTaskState();
}

class _EditTaskState extends State<EditTask> {
  DateTime? selectedDate;
  late TaskModel task;

  TextEditingController titleController = TextEditingController();
  TextEditingController disController = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    task = ModalRoute.of(context)!.settings.arguments as TaskModel;
    titleController.text = task.title;
    disController.text = task.discrebtion;
    selectedDate = task.date;
  }

  @override
  void dispose() {
    titleController.dispose();
    disController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SettingsProvider settingsProvider=Provider.of<SettingsProvider>(context);
    bool isDark=settingsProvider.isDarkMode;

    String formattedDate1 = FLDateTime.formatCustom(DateTime.now(), 'DD/MM/YYYY');
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  color: AppTheme.primary,
                  height: MediaQuery.of(context).size.height * 0.2,
                ),
                Padding(
                  padding: const EdgeInsets.all(20).add(EdgeInsets.only(top: 50)),
                  child: Row(
                    children: [
                      ElevatedButton(
                        style:ElevatedButton.styleFrom(backgroundColor:
                        Colors.white,enableFeedback: false),
                        onPressed: () => Navigator.of(context).pop(),
                        child: Icon(Icons.keyboard_backspace,color:Colors.black ,),
                      ),
                      SizedBox(width: 20),
                      Text(
                        AppLocalizations.of(context)!.todolist,
                        style: Theme.of(context).textTheme.titleMedium,
                      )
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 140).add(EdgeInsets.symmetric(horizontal: 45)),
                  child:
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: isDark?AppTheme.bottomNav:AppTheme.white
                    ),
                    height: MediaQuery.of(context).size.height * 0.7,
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                           AppLocalizations.of(context)!.edittask,
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                          SizedBox(height: 40),
                          DefultText(
                            maxLines: 1,
                            controller: titleController,
                            hintext: AppLocalizations.of(context)!.enteredittitle
                          ),
                          DefultText(
                            maxLines: 5,
                            controller: disController,
                            hintext: AppLocalizations.of(context)!.entereditdis,
                          ),
                          SizedBox(height: 20),
                          Text(
                     AppLocalizations.of(context)!.select,
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                          SizedBox(height: 20),
                          InkWell(
                            child: Text(
                              selectedDate == null
                                  ? formattedDate1
                                  : FLDateTime.formatCustom(selectedDate!, 'DD/MM/YYYY'),
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                            onTap: pickDate,
                          ),
                          SizedBox(height: 30),
                          Container(
                            height: 50,
                            width: 245,
                            child: ElevatedButton(
                              onPressed: () async {
                                final userId = FirebaseAuth.instance.currentUser!.uid;

                                if (titleController.text.isEmpty || disController.text.isEmpty || selectedDate == null) {
                                  Fluttertoast.showToast(msg: 'Please fill in all fields');
                                  return;
                                }

                                TaskModel updatedTask = TaskModel(
                                  id: task.id,
                                  title: titleController.text,
                                  discrebtion: disController.text,
                                  date: selectedDate!,
                                  isDone: task.isDone,
                                );

                                await FirebaseFunction.updateTaskFirestore(updatedTask, userId).then((_) {
                                  Navigator.of(context).pop();
                                  Provider.of<TasksProvider>(context, listen: false).getAllTasks(userId);
                                  Fluttertoast.showToast(
                                    msg: 'The task has been edited successfully.',
                                    toastLength: Toast.LENGTH_LONG,
                                    gravity: ToastGravity.BOTTOM,
                                    backgroundColor: Colors.green,
                                    textColor: Colors.white,
                                  );
                                });
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppTheme.primary,
                                foregroundColor: AppTheme.white,
                              ),
                              child: Text(
                                AppLocalizations.of(context)!.save,
                                style: TextStyle(fontSize: 18, color: Colors.white),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void pickDate() async {
    DateTime now = DateTime.now();
    DateTime today = DateTime(now.year, now.month, now.day);

    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate != null && selectedDate!.isAfter(today) ? selectedDate! : today,
      firstDate: today,
      lastDate: DateTime(2025, 12, 31),
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }
}
