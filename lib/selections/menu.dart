import 'dart:developer';

import 'package:flutter/material.dart';

class MenuExample extends StatefulWidget {
  const MenuExample({super.key});

  @override
  State<MenuExample> createState() => _MenuExampleState();
}

class _MenuExampleState extends State<MenuExample> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("PopUpMenu"), actions: [PopupMenuButton(
        icon: Icon(Icons.more_vert),
        onSelected: (value){
          if (value=="profile") {
            log("Profile selected");
          }

        },
        itemBuilder: (context) {
        return [
          PopupMenuItem(value: "profile" ,child: Text("Profile")),
          PopupMenuItem(value: "settings" ,child: Text("Settings")),
          PopupMenuItem(value: "privacy" ,child: Text("Privacy")),



        ];
      },)],),
    );
  }
}