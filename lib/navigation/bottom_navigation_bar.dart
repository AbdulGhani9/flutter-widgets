import 'dart:developer';

import 'package:flutter/material.dart';

class BottomNavigationBarPractice extends StatefulWidget {
  const BottomNavigationBarPractice({super.key});

  @override
  State<BottomNavigationBarPractice> createState() => _BottomNavigationBarPracticeState();
}

class _BottomNavigationBarPracticeState extends State<BottomNavigationBarPractice> {
   int isSelected=0;
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("Bottom Navigation Bar")),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: isSelected,
        onTap: (index) {
          log("Selected tab: $index");
          setState(() {
            isSelected=index;
          });
        },
        type: BottomNavigationBarType.fixed,
        elevation: 8,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        iconSize: 30,
        selectedIconTheme: IconThemeData(size: 35, color: Colors.blue),
        unselectedIconTheme: IconThemeData(size: 25, color: Colors.grey),
        selectedFontSize: 16,
        unselectedFontSize: 12,
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
        unselectedLabelStyle: TextStyle(fontStyle: FontStyle.italic),
        showSelectedLabels: true,
        showUnselectedLabels: true,
        mouseCursor: SystemMouseCursors.click,
        enableFeedback: true,
        landscapeLayout: BottomNavigationBarLandscapeLayout.centered,
        useLegacyColorScheme: false,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home",activeIcon: Icon(Icons.home_max_outlined, color: Colors.black12,)),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
