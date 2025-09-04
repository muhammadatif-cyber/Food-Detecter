import 'package:flutter/material.dart';
import 'package:fooddetecter/Models/authmodels/Signup_and_Login_provider.dart';
import 'package:fooddetecter/screens/Signupscreen.dart';
import 'package:fooddetecter/screens/homescreen.dart';
import 'package:provider/provider.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  final _formkey = GlobalKey<FormState>();
  final _emailcontroller = TextEditingController();
  final _passwordcontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final authprovider = Provider.of<LoginProvider>(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Form(
          key: _formkey,
          child: Column(
            children: [
              SizedBox(height: 120),
              Text(
                'Login Your Account !',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
              ),
              SizedBox(height: 100),
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  children: [
                    TextFormField(
                      controller: _emailcontroller,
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
                          value!.isEmpty ? 'Please Enter  Email' : null,
                    ),
                    SizedBox(height: 15),
                    TextFormField(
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
                          value!.isEmpty ? 'Please Enter Password ' : null,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {},
                          child: Text(
                            'Forgot Password',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.indigoAccent,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                    authprovider.isLoading
                        ? CircularProgressIndicator()
                        : ElevatedButton(
                            onPressed: () async {
                              if (_formkey.currentState!.validate()) {
                                await authprovider.SignIN(
                                  _emailcontroller.text.trim(),
                                  _passwordcontroller.text.trim(),
                                );
                              }
                              // if (authprovider.error != null) {
                              //   ScaffoldMessenger.of(context).showSnackBar(
                              //     SnackBar(content: Text(authprovider.error!)),
                              //   );
                              // } else if (authprovider.user != null) {
                              //   Navigator.pushReplacement(
                              //     context,
                              //     MaterialPageRoute(
                              //       builder: (context) =>
                              //           Homescreen(user: authprovider.user!),
                              //     ),
                              //   );
                              // }

                              if (authprovider.user != null) {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        Homescreen(user: authprovider.user!),
                                  ),
                                );
                              } else {
                                print(authprovider.error.toString());
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(authprovider.error!)),
                                );
                              }
                            },
                            child: Text(
                              'Login Account',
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
                                borderRadius: BorderRadius.circular(12),
                                side: BorderSide(
                                  width: 0.5,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                    SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Loginscreen(),
                              ),
                            );
                          },
                          child: Text(
                            'Create Acount',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.indigoAccent,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
