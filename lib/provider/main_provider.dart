import 'package:flutter/material.dart';

class MainProvider extends ChangeNotifier {
  int pickedIndex =0;
    void pickedCategory (){
    if (pickedIndex == 0){
      pickedIndex =1;
    }else{pickedIndex =0;}
    notifyListeners();
  }

}