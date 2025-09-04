import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Splashprovider with ChangeNotifier {
  bool? islogin;
  User? user;

  Splashprovider() {
    _startTimer();
  }

  void _startTimer() {
    Timer(const Duration(seconds: 4), checkUser);
  }

  void checkUser() {
    user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      print('User Already Exist');
      islogin = true;
    } else {
      print('User Not Login');
      islogin = false;
    }
    notifyListeners();
  }
}
