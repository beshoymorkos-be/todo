import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:todo/auth/regrister.dart';
import 'package:todo/auth/user_provider.dart';
import 'package:todo/firebase_function.dart';
import 'package:todo/task_tab/defult_text.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../app_theme.dart';
import '../home_screen.dart';
class Login extends StatefulWidget {
  static const routeName='login';

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  TextEditingController emailController=TextEditingController();

  TextEditingController passordController=TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(
      title: Text(AppLocalizations.of(context)!.login),
    ),
      body: Form(
        key: _formKey,
        child: Padding(

          padding:  EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 15,),
              DefultText(controller: emailController,
                hintext: 'Email',
                maxLines: 1,
                validator: (value){
                  if(value==null||value.trim().length<5){
                    return'Email can not be less 5';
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
                    return'Passord can not be less 8';
                  }
                  return null;

                },
              ),
              SizedBox(height: 30,),
              Container(
                width: double.infinity,
                child: ElevatedButton(onPressed: () {
                  if (_formKey.currentState!.validate()) {

                    FirebaseFunction.login(email: emailController.text,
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
                },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primary,
                      foregroundColor: AppTheme.white,
                    ),
                    child: Text('Login',
                      style: TextStyle(
                          fontSize: 28,color: Colors.white),)),
              ),
              SizedBox(height: 30,),
              TextButton(onPressed: ()=>
                  Navigator.of(context).pushReplacementNamed(Regrister.routeName)
                  ,
                  child:Text('Dont have an accuont') )
            ],
          ),
        ),
      ),);
  }
}
