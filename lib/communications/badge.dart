import 'package:flutter/material.dart';

class BadgePractice extends StatelessWidget {
  const BadgePractice({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,

        items: [
          BottomNavigationBarItem(
            icon: Badge(label: Text("2"), child: Icon(Icons.email)),
            label: "Email",
          ),

          BottomNavigationBarItem(
            icon: Badge(label: Text("8"), child: Icon(Icons.home)),
            label: "Home",
          ),
        ],
      ),
    );
  }
}
