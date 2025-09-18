import 'package:flutter/widgets.dart';

class SelectedTerms with ChangeNotifier {
  bool isSelected = false;
  void changeTerms(){
    isSelected=!isSelected;
    notifyListeners();
  }
}