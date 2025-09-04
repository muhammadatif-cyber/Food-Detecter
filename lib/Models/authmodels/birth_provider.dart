import 'package:flutter/widgets.dart';

class BirthProvider with ChangeNotifier {
  int date = 1;
  final int maxdate = 31;

  int year = 1920;
  final int maxyear = DateTime.now().year;

  int month = 1;
  final int maxmonth = 12;

  // --- start date -- ///
  void increamentdate() {
    if (date < maxdate) {
      date++;
      notifyListeners();
    }
  }

  void decreamnet() {
    if (date > 1) {
      date--;
      notifyListeners();
    }
  }

  //// end date ////

  //// start year ////
  void increamentyear() {
    if (year <= maxyear) {
      year++;
      notifyListeners();
    }
  }

  void decreamentyear() {
    if (year > 1920) {
      year--;
      notifyListeners();
    }
  }

  //// end year ///

  //// start month ///

  void increamentmonth() {
    if (month < maxmonth) {
      month++;
      notifyListeners();
    }
  }

  void decreamentmonth() {
    if (month > 1) {
      month--;
      notifyListeners();
    }
  }
  //// end of month ///// 
}
