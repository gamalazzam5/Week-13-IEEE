import 'package:flutter/cupertino.dart';

class UserInfo extends ChangeNotifier {
  String userName = '';
  String email = '';
  String password = '';
  String phone = '';

  void setUserInfo({
    required String name,
    required String mail,
    required String mobile,
    required String pass,
}){
userName = name;
email= mail;
phone = mobile;
password = pass;
notifyListeners();
}
}