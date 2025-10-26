import 'package:flutter/cupertino.dart';
import 'package:todo/auth/user_model.dart';

class UserProvider with ChangeNotifier{
  UserModel? currentUser;
  void upDateUser(UserModel user){
    currentUser=user;
    notifyListeners();
  }
}