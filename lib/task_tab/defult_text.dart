import 'package:flutter/material.dart';

class DefultText extends StatelessWidget {
  TextEditingController? controller;
  String hintext;
  int maxLines;
  DefultText({
    required this.controller,required this.hintext,
    required this.maxLines,
});
  @override
  Widget build(BuildContext context) {
    return  TextFormField(
      decoration: InputDecoration(hintText: hintext),
        maxLines: maxLines,
      controller:controller,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter some text';
        }
        return null;
      },

    );

  }
}
