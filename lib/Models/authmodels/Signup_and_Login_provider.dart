import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginProvider with ChangeNotifier {
  FirebaseAuth _auth = FirebaseAuth.instance;

  User? _user;
  bool _isloading = false;
  String? _error;

  User? get user => _user;
  bool get isLoading => _isloading;
  String? get error => _error;

  //// lets making the signup with email and password ///

  Future<void> signup(String email, String password) async {
    try {
      _isloading = true;
      _error = null;
      notifyListeners();

      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      _user = userCredential.user;
    } on FirebaseAuthException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = "An unexpected error occurred";
    } finally {
      _isloading = false;
      notifyListeners();
    }
  }

  //// create Function for the Sign In ////

  Future<void> SignIN(String email, String password) async {
    try {
      _isloading = true;
      _error = null;
      notifyListeners();

      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      _user = userCredential.user;
    } on FirebaseAuthException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = "An unexpected error occurred";
    } finally {
      _isloading = false;
      notifyListeners();
    }
  }

  ///// lets making the function for the SignOut user
  /// Sign Out
  Future<void> signOut() async {
    await _auth.signOut();
    _user = null;
    notifyListeners();
  }
}
