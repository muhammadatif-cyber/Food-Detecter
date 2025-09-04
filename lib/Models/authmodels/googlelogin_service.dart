// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/foundation.dart';
// import 'package:google_sign_in/google_sign_in.dart';

// class LoginWithGoogleProvider with ChangeNotifier {
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   final GoogleSignIn _googleSignIn = GoogleSignIn();

//   User? _user;
//   bool _loading = false;

//   User? get user => _user;
//   bool get isLoading => _loading;
//   bool get isLoggedIn => _user != null;

//   /// Sign in with Google
//   Future<void> signInWithGoogle() async {
//     try {
//       _loading = true;
//       notifyListeners();

//       final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
//       if (googleUser == null) {
//         _loading = false;
//         notifyListeners();
//         return;
//       }

//       final googleAuth = await googleUser.authentication;

//       final credential = GoogleAuthProvider.credential(
//         accessToken: googleAuth.accessToken,
//         idToken: googleAuth.idToken,
//       );

//       final userCredential = await _auth.signInWithCredential(credential);
//       _user = userCredential.user;

//     } catch (e) {
//       debugPrint("Google Sign-In Error: $e");
//     } finally {
//       _loading = false;
//       notifyListeners();
//     }
//   }

//   /// Sign out user
//   Future<void> signOut() async {
//     await _googleSignIn.signOut();
//     await _auth.signOut();
//     _user = null;
//     notifyListeners();
//   }
// }
