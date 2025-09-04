import 'package:flutter/material.dart';

class HeigthProvider with ChangeNotifier {
  int ft = 1;
  final maxft = 10;

  int inch = 1;
  final maxinch = 12;

  int centimeter = 1;
  final maxcentimeter = 250;

  ///// ft function //
  void increaseft() {
    if (ft < maxft) {
      ft++;
      notifyListeners();
    }
  }

  void decreaseft() {
    if (ft > 1) {
      ft--;
      notifyListeners();
    }
  }
  //// end function of ft////

  //// start inch function ////

  void increaseinnch() {
    if (inch < maxinch) {
      inch++;
      notifyListeners();
    }
  }

  void decreaseinch() {
    if (inch > 1) {
      inch--;
      notifyListeners();
    }
  }

  ///////end of inch function ////

  /////start of centimeter ///

  void increasecentimeter() {
    if (centimeter < maxcentimeter) {
      centimeter++;
      notifyListeners();
    }
  }

  void decreasecentimeter() {
    if (centimeter > 1) {
      centimeter--;
      notifyListeners();
    }
  }

  //// end of the centimeter function /// 
}
