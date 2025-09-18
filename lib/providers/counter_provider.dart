import 'package:flutter/cupertino.dart';

class CounterProvider extends ChangeNotifier {
  int counter = 0;
  void inc(){
    counter++;
    notifyListeners();
  }
  void dec(){
    if(counter>0){
      counter--;
      notifyListeners();
    }else{
      return ;
    }
  }
}