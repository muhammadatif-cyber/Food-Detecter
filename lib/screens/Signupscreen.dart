import 'package:flutter/material.dart';
import 'package:fooddetecter/Models/authmodels/Signup_and_Login_provider.dart';
import 'package:fooddetecter/screens/homescreen.dart';
import 'package:fooddetecter/screens/signIN_screen.dart';
import 'package:provider/provider.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  final _formkey = GlobalKey<FormState>();
  final _namecontroller = TextEditingController();
  final _emailcontroller = TextEditingController();
  final _passwordcontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final authprovider = Provider.of<LoginProvider>(context);
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 100),
              Text(
                'Create Your Account!',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
              ),
              SizedBox(height: 12),
              Form(
                key: _formkey,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _namecontroller,
                        decoration: InputDecoration(
                          hintText: 'Enter Name ',
                          prefixIcon: Icon(Icons.abc),
                          hintStyle: TextStyle(fontWeight: FontWeight.bold),
                          fillColor: Colors.grey,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.black),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.black),
                          ),
                        ),
                        validator: (value) =>
                            value!.isEmpty ? 'Please Enter Name ' : null,
                      ),
                      SizedBox(height: 15),
                      TextFormField(
                        controller: _emailcontroller,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          hintText: 'Enter Email ',
                          prefixIcon: Icon(Icons.mail),
                          hintStyle: TextStyle(fontWeight: FontWeight.bold),
                          fillColor: Colors.grey,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.black),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.black),
                          ),
                        ),
                        validator: (value) =>
                            value!.isEmpty ? 'Please Enter Email ' : null,
                      ),
                      SizedBox(height: 15),
                      TextFormField(
                        obscureText: true,
                        controller: _passwordcontroller,
                        decoration: InputDecoration(
                          hintText: 'Enter Password ',
                          prefixIcon: Icon(Icons.lock),
                          hintStyle: TextStyle(fontWeight: FontWeight.bold),
                          fillColor: Colors.grey,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.black),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.black),
                          ),
                        ),
                        validator: (value) =>
                            value!.isEmpty ? 'Please Enter Password' : null,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 15),
              Text(
                '-----------------OR-----------------',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
              ),
              SizedBox(height: 15),
              GestureDetector(
                onTap: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 300,
                      height: 60,
                      decoration: BoxDecoration(
                        // color: Colors.black,
                        border: Border.all(width: 0.5, color: Colors.black),
                        borderRadius: BorderRadius.circular(21),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundImage: AssetImage('assets/images.jpeg'),
                            radius: 32,
                          ),
                          SizedBox(width: 12),
                          Text(
                            'SignIn With Google',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 22,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already You have Account ! ',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => SigninScreen()),
                      );
                    },
                    child: Text(
                      'Login',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.indigoAccent,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40),
              authprovider.isLoading
                  ? CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: () async {
                        if (_formkey.currentState!.validate()) {
                          await authprovider.signup(
                            _emailcontroller.text.trim(),
                            _passwordcontroller.text.trim(),
                          );

                          if (authprovider.error != null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(authprovider.error!)),
                            );
                          } else if (authprovider.user != null) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    Homescreen(user: authprovider.user!),
                              ),
                            );
                          }
                        }
                      },
                      child: Text(
                        'Create Account',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          fontSize: 22,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 90,
                        ),
                        shape: RoundedRectangleBorder(
                          side: BorderSide(color: Colors.black, width: 0.5),
                          borderRadius: BorderRadius.circular(13),
                        ),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
