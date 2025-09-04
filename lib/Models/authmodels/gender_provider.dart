import 'package:flutter/material.dart';

class GenderProvider with ChangeNotifier {
  String? _selectedgender;
  String? get Selectedgender => _selectedgender;

  void selectedgender(String gender) {
    _selectedgender = gender;
    notifyListeners();
  }
}
