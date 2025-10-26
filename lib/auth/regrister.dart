import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:todo/auth/login.dart';
import 'package:todo/auth/user_provider.dart';
import 'package:todo/firebase_function.dart';
import 'package:todo/home_screen.dart';
import 'package:todo/task_tab/defult_text.dart';

import '../app_theme.dart';
class Regrister extends StatefulWidget {
  static const routeName='/';

  @override
  State<Regrister> createState() => _RegristerState();
}

class _RegristerState extends State<Regrister> {
  TextEditingController nameController=TextEditingController();

  TextEditingController emailController=TextEditingController();

  TextEditingController passordController=TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      title: Text('Creat accuont'),
    ),
      body: Center(
        child: SingleChildScrollView(

          child: Form(
          key: _formKey,
            child: Padding(
              padding:  EdgeInsets.symmetric(horizontal: 20),
              child: Column(

                children: [
                  DefultText(controller: nameController,
                    hintext: 'Name',
                    maxLines: 1,
                    validator: (value){
                      if(value==null||value.trim().length<3){
                        return'name can not be less 3';
                      }
                      return null;
                    },),
                  SizedBox(height: 15,),
                  DefultText(controller: emailController,
                      hintext: 'Email',
                      maxLines: 1,
                    validator: (value){
                      if(value==null||value.trim().length<5){
                        return'Email can not be less 3';
                      }
                      return null;
                    },),
                  SizedBox(height: 15,),
                  DefultText(controller: passordController,
                      hintext: 'Passord',
                      maxLines: 1,
                      isPassord: true,
                      validator: (value){
            if(value==null||value.trim().length<8){
            return'Passord can not be less 3';
            }
            return null;

            },
                   ),
                  SizedBox(height: 30,),
                  Container(
                    width: double.infinity,
                    child: ElevatedButton(onPressed: () {
                            register();
                    },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primary,
                          foregroundColor: AppTheme.white,
                        ),
                        child: Text('Creat account',
                          style: TextStyle(
                            fontSize: 28,color: Colors.white),)),
                  ),
                  SizedBox(height: 30,),
                  TextButton(onPressed: ()=>
                    Navigator.of(context).pushReplacementNamed(Login.routeName)
                  ,
                      child:Text("Already have an acconut") )
                ],
                  ),
            ),
          ),
        ),
      ),
    );
  }
  void register()async{
    if (_formKey.currentState!.validate()) {

      FirebaseFunction.register(
          name: nameController.text, email: emailController.text,
          password: passordController.text).then((user){
            Provider.of<UserProvider>(context,listen:false).upDateUser(user);
        Navigator.of(context).pushReplacementNamed(HomeScreen.routeName);
      }).catchError(

              (error){
            String? messege;
            if(error is FirebaseAuthException){
              messege =error.message;
            }
            Fluttertoast.showToast(
                msg:messege?? 'Error',
                toastLength: Toast.LENGTH_LONG,
                gravity: ToastGravity.CENTER,
                timeInSecForIosWeb: 5,
                backgroundColor: Colors.red,
                textColor: Colors.white,
                fontSize: 16.0
            );
            print('Error');
          }
      );
    }
  }
}
