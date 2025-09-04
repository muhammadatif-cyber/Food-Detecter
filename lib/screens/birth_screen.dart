import 'package:flutter/material.dart';
import 'package:fooddetecter/Models/authmodels/birth_provider.dart';
import 'package:fooddetecter/screens/genderscreen.dart';
import 'package:provider/provider.dart';

class BirthScreen extends StatefulWidget {
  const BirthScreen({super.key});

  @override
  State<BirthScreen> createState() => _BirthScreenState();
}

class _BirthScreenState extends State<BirthScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<BirthProvider>(context);

    return Scaffold(
      body: Column(
        // mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 120),
          Text(
            'Enter Your Birth!',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 32,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 170),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Container(
                  height: 160,
                  width: 120,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    border: BoxBorder.all(color: Colors.black, width: 1),
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        IconButton(
                          onPressed: provider.increamentyear,
                          icon: Icon(Icons.keyboard_arrow_up, size: 45),
                        ),
                        // SizedBox(height: 8),
                        Container(
                          color: const Color.fromARGB(77, 220, 182, 182),
                          height: 55,
                          child: Center(
                            child: Text(
                              '${provider.year}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),
                        // SizedBox(height: 9),
                        IconButton(
                          onPressed: provider.decreamentyear,
                          icon: Icon(Icons.keyboard_arrow_down, size: 45),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8),
              Container(
                height: 160,
                width: 60,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(45),
                  border: BoxBorder.all(color: Colors.black, width: 1),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      IconButton(
                        onPressed: provider.increamentmonth,
                        icon: Icon(Icons.keyboard_arrow_up, size: 45),
                      ),
                      // SizedBox(height: 10),
                      Container(
                        height: 55,
                        color: const Color.fromARGB(77, 220, 182, 182),
                        child: Center(
                          child: Text(
                            '${provider.month}', // ✅ correct instance
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),
                      // SizedBox(height: 10),
                      IconButton(
                        onPressed: provider.decreamentmonth,
                        icon: Icon(Icons.keyboard_arrow_down, size: 45),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 20),
              Container(
                height: 160,
                width: 60,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(45),
                  border: BoxBorder.all(color: Colors.black, width: 1),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      IconButton(
                        onPressed: provider.increamentdate,
                        icon: Icon(Icons.keyboard_arrow_up, size: 45),
                      ),
                      // SizedBox(height: 10),
                      Container(
                        height: 55,
                        color: const Color.fromARGB(77, 220, 182, 182),
                        child: Center(
                          child: Text(
                            '${provider.date}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),
                      // SizedBox(height: 10),
                      IconButton(
                        onPressed: provider.decreamentmonth,
                        icon: Icon(Icons.keyboard_arrow_down, size: 45),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: [
              SizedBox(width: 70),
              Text(
                'Year',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  fontSize: 22,
                ),
              ),
              SizedBox(width: 90),
              Text(
                'Month',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  fontSize: 22,
                ),
              ),
              SizedBox(width: 65),
              Text(
                'Date',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  fontSize: 22,
                ),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Genderscreen()),
              );
            },
            child: Text(
              'Next',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
          ),
        ),
      ),
    );
  }
}
