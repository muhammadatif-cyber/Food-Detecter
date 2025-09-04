import 'package:flutter/material.dart';
import 'package:fooddetecter/screens/heigth_screen.dart';
import 'package:provider/provider.dart';
import 'package:fooddetecter/Models/authmodels/gender_provider.dart';

class Genderscreen extends StatelessWidget {
  const Genderscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final genderProvider = Provider.of<GenderProvider>(context);

    // widget for each option
    Widget genderBox(String text) {
      final isSelected = genderProvider.Selectedgender == text;
      return GestureDetector(
        onTap: () => genderProvider.selectedgender(text),
        child: Container(
          width: 150,
          height: 70,
          margin: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected ? Colors.black : Colors.grey,
              width: isSelected ? 3 : 0.5, // ✅ bold border if selected
            ),
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 28,
                color: isSelected ? Colors.black : Colors.grey,
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 200),
            const Text(
              'Select Your Gender!',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 32,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 40),
            genderBox("Male"),
            genderBox("Female"),
            genderBox("Other"),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ElevatedButton(
          onPressed: () {
            if (genderProvider.Selectedgender != null) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HeigthScreen()),
              );
            }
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
