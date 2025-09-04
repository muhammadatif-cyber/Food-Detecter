import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:fooddetecter/Models/authmodels/Signup_and_Login_provider.dart';
import 'package:fooddetecter/Models/authmodels/birth_provider.dart';
import 'package:fooddetecter/Models/authmodels/gender_provider.dart';
import 'package:fooddetecter/Models/authmodels/heigth_provider.dart';
import 'package:fooddetecter/Models/home_screen_provider.dart';
import 'package:fooddetecter/Models/splashprovider.dart';
import 'package:fooddetecter/firebase_options.dart';
import 'package:fooddetecter/screens/splashscreen.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => Splashprovider()),
        ChangeNotifierProvider(create: (_) => BirthProvider()),
        ChangeNotifierProvider(create: (_) => GenderProvider()),
        ChangeNotifierProvider(create: (_) => HeigthProvider()),
        ChangeNotifierProvider(create: (_) => LoginProvider()),
        ChangeNotifierProvider(create: (_) => HomeScreenProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Food detecter',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: Splashscreen(),
      ),
    );
  }
}
