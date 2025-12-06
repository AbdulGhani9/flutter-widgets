import 'package:flutter/material.dart';

class SnakbarPractice extends StatelessWidget {
  const SnakbarPractice({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Thanks for comming!'),
              backgroundColor: Colors.lightGreen,
              duration: Duration(seconds: 3),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          );
        },
        child: Text("Click"),
      ),
    );
  }
}
