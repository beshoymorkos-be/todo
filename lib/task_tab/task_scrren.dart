import 'package:flutter/material.dart';
import 'package:todo/app_theme.dart';

class TaskScrren extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      margin: EdgeInsets.symmetric(vertical: 15,horizontal: 20),
      decoration: BoxDecoration(
        color: AppTheme.white,
            borderRadius: BorderRadius.circular(15)
      ),
      child: Row(
        children: [
          Container(
            width: 4,height: 62,color: AppTheme.primary,
          ),
          SizedBox(width: 20,),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('play basketbool',style: Theme.of(context).textTheme.titleMedium,),

        Text('play basketbool',style: Theme.of(context).textTheme.titleSmall,)
            ],
          ),
          Spacer(),
          Container(
            decoration: BoxDecoration(
              color: AppTheme.primary,
              borderRadius: BorderRadius.circular(10)
            ),
            padding: EdgeInsets.symmetric(horizontal: 14,),
            child: Icon(Icons.check,size: 40,color: AppTheme.white,),
          )

        ],
      ),
    );
  }}