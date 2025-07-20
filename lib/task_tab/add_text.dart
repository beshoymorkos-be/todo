import 'package:flutter/material.dart';
import 'package:flutter_datetime_format/flutter_datetime_format.dart';
import 'package:todo/app_theme.dart';
import 'defult_text.dart';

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
    return Form(
      key: _formKey,
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(children: [
          Text('add new task',style: Theme.of(context).textTheme.titleMedium,),
          DefultText(maxLines:1 ,
            controller:titleController ,

            hintext: 'Enter your task',),

          DefultText(maxLines:5 ,
            controller:disController ,

            hintext: 'Enter your discrbsion',),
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
             return ;


          }
          },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary,
                foregroundColor: AppTheme.white,
              ),
              child: Text('Submit',style: TextStyle(fontWeight: FontWeight.bold
          ,fontSize: 32,color: Colors.white),))
      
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
}
