import 'package:flutter/material.dart';
import 'package:fooddetecter/Models/splashprovider.dart';
import 'package:fooddetecter/screens/birth_screen.dart';
import 'package:fooddetecter/screens/homescreen.dart';
import 'package:provider/provider.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  Widget build(BuildContext context) {
    Provider.of<Splashprovider>(context, listen: false).user;
    return Consumer<Splashprovider>(
      builder: (context, splashProvider, child) {
        if (splashProvider.islogin == null) {
          // Show loader while checking login status
          return Scaffold(
            backgroundColor: const Color.fromARGB(255, 196, 237, 233),
            body: Center(
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0, end: 1),
                duration: const Duration(seconds: 2),
                builder: (context, value, child) {
                  return Transform.scale(scale: value, child: child);
                },
                child: Text(
                  'Wellcome to Food Detecter App ',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                ),
              ),
            ),
          );
        } else if (splashProvider.islogin == true) {
          // Navigate to home if logged in
          return Homescreen(user: splashProvider.user!);
        } else {
          // Navigate to birth screen if not logged in
          return BirthScreen();
        }
      },
    );
  }
}
