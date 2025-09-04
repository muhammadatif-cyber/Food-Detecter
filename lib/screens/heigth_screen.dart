import 'package:flutter/material.dart';
import 'package:fooddetecter/Models/authmodels/heigth_provider.dart';
import 'package:fooddetecter/screens/Signupscreen.dart';
import 'package:provider/provider.dart';

class HeigthScreen extends StatefulWidget {
  const HeigthScreen({super.key});

  @override
  State<HeigthScreen> createState() => _HeigthScreenState();
}

class _HeigthScreenState extends State<HeigthScreen> {
  @override
  Widget build(BuildContext context) {
    final heightProvider = Provider.of<HeigthProvider>(context);
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 150),
            Text(
              'Enter Your Height!',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
            ),
            SizedBox(height: 70),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 200,
                  height: 70,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.black, width: 1),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      IconButton(
                        onPressed: heightProvider.decreaseft,
                        icon: Icon(Icons.arrow_left, size: 50),
                      ),
                      Text(
                        '${heightProvider.ft}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 32,
                        ),
                      ),
                      IconButton(
                        onPressed: heightProvider.increaseft,
                        icon: Icon(Icons.arrow_right, size: 50),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 10),
                Text(
                  'Ft',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
                ),
              ],
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(left: 35.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 200,
                    height: 70,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.black, width: 1),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        IconButton(
                          onPressed: heightProvider.decreaseinch,
                          icon: Icon(Icons.arrow_left, size: 50),
                        ),
                        Text(
                          '${heightProvider.inch}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 32,
                          ),
                        ),
                        IconButton(
                          onPressed: heightProvider.increaseinnch,
                          icon: Icon(Icons.arrow_right, size: 50),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 10),
                  Text(
                    'Inch',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(left: 25.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 200,
                    height: 70,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.black, width: 1),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        IconButton(
                          onPressed: heightProvider.decreasecentimeter,
                          icon: Icon(Icons.arrow_left, size: 50),
                        ),
                        Text(
                          '${heightProvider.centimeter}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 32,
                          ),
                        ),
                        IconButton(
                          onPressed: heightProvider.increasecentimeter,
                          icon: Icon(Icons.arrow_right, size: 50),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 10),
                  Text(
                    'Cm',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ElevatedButton(
          onPressed:
              (heightProvider.ft == 1 &&
                  heightProvider.inch == 1 &&
                  heightProvider.centimeter == 1)
              ? null
              : () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => Loginscreen()),
                  );
                },

          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            disabledBackgroundColor: Colors.grey,
          ),
          child: const Text(
            'Next',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
