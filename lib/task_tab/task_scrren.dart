import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/app_theme.dart';
import 'package:todo/edit_task.dart';
import 'package:todo/firebase_function.dart';
import 'package:todo/settings_tab/settings_provider.dart';
import 'package:todo/task_tab/task-model.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import '../auth/user_provider.dart';
import '../tasks_provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class TaskScrren extends StatefulWidget {
TaskScrren(this.task);
TaskModel task;

  @override
  State<TaskScrren> createState() => _TaskScrrenState();
}

class _TaskScrrenState extends State<TaskScrren> {
  @override
  Widget build(BuildContext context) {
    SettingsProvider settingsProvider=Provider.of<SettingsProvider>(context);
    bool isDark=settingsProvider.isDarkMode;
    final userId= Provider.of<UserProvider>(context,listen: false).currentUser!.id;
    return Stack(
      children: [
        Container(
          margin: EdgeInsets.symmetric(vertical: 15,horizontal: 20),
          child: Slidable(
            key: ValueKey(widget.task.id)
          ,
              startActionPane: ActionPane(
               motion: ScrollMotion(),
                dismissible: DismissiblePane(onDismissed: () {}),
                children:  [
                SlidableAction(

                  onPressed:(_){
                    final userId= Provider.of<UserProvider>(context,listen: false).currentUser!.id;

                    FirebaseFunction.deldtTaslFirestore(widget.task.id,userId).then((_)=>

          Provider.of<TasksProvider>(context,listen: false).getAllTasks(userId)
                    );
          },
                  backgroundColor: Color(0xFFFE4A49),
                  foregroundColor: Colors.white,
                  icon: Icons.delete,
                  label:AppLocalizations.of(context)!.delet
                ),
            ],
              ),

            child: InkWell(
              child: Container(
                padding: EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: isDark?AppTheme.bottomNav:AppTheme.white,
                      borderRadius: BorderRadius.circular(15)
                ),
                child: Row(
                  children: [
                    Container(
                      width: 4,height: 62,color:widget.task.isDone==true?AppTheme.green:
                    AppTheme.primary,
                    ),
                    SizedBox(width: 20,),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.task.title,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: widget.task.isDone==true?AppTheme.green:
                                AppTheme.primary
                          ),),
                  Text(widget.task.discrebtion,
                    style: Theme.of(context).textTheme.titleSmall,)
                      ],
                    ),

                  ],
                ),
              ),
              onTap: ()=> Navigator.of(context).pushNamed(EditTask.routeName
              ,arguments:widget.task,
            ),

          ),

          )
        ),

        PositionedDirectional(
         end: 30,
          top: 40,
          child: InkWell(
            child: widget.task.isDone==true?
                Text('isDone',style: TextStyle(fontSize: 28,color: AppTheme.green),):
            Container(
              decoration: BoxDecoration(
                  color: AppTheme.primary,
                  borderRadius: BorderRadius.circular(10)
              ),
              padding: EdgeInsets.symmetric(horizontal: 14,),
              child: Icon(Icons.check,size: 40,color: AppTheme.white,),
            ),
            onTap: (){
              widget.task.isDone=!widget.task.isDone;
              FirebaseFunction.updateUser(userId, widget.task);
              setState(() {
                
              });
            },

          ),
        )
      ],
    );
  }
}
class CopyText {
  final TaskModel task;
  CopyText(this.task);
}
