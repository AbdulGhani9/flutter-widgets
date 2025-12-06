import 'package:flutter/material.dart';

class ChipExample extends StatefulWidget {
  const ChipExample({super.key});

  @override
  State<ChipExample> createState() => _ChipExampleState();
}

class _ChipExampleState extends State<ChipExample> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Chip(
          label: Text("Hello"),
          avatar: CircleAvatar(child: Text("H")),
          backgroundColor: Colors.grey,
          deleteIcon: Icon(Icons.close),
          onDeleted: () {},
          shape: StadiumBorder(),
          labelStyle: TextStyle(),
          padding: EdgeInsets.all(8),
        ),
      ),
    );
  }
}
