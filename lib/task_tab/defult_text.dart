import 'package:flutter/material.dart';

class DefultText extends StatefulWidget {
  TextEditingController? controller;
  String hintext;
  int maxLines;
  bool isPassord;
  String? Function(String?)?validator;
  DefultText({
    required this.controller,required this.hintext,
    required this.maxLines,this.validator,this.isPassord=false
});

  @override
  State<DefultText> createState() => _DefultTextState();
}

class _DefultTextState extends State<DefultText> {
  bool isOb=false;
  @override
  Widget build(BuildContext context) {
    return  TextFormField(
        style:  Theme.of(context).textTheme.titleSmall,
      decoration: InputDecoration(

          hintStyle:  Theme.of(context).textTheme.titleSmall,
          hintText: widget.hintext,

          suffixIcon:widget.isPassord? IconButton(onPressed: (){
        isOb=!isOb;
        setState(() {

        });
          }, icon:Icon(
          isOb ?
          Icons.visibility_off_outlined:
          Icons.visibility_outlined)
          ):null
      ),
        maxLines: widget.maxLines,
      controller:widget.controller,
      validator:widget.validator ,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      obscureText: isOb,
      

    );

  }
}
