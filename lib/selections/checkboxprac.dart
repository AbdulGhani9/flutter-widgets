import 'package:flutter/material.dart';

class CheckBoxExample extends StatefulWidget {
  const CheckBoxExample({super.key});

  @override
  State<CheckBoxExample> createState() => _CheckBoxExampleState();
}

class _CheckBoxExampleState extends State<CheckBoxExample> {
  bool isChecked = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("CheckBox")),
      body: Center(
        child: Checkbox(
         
          activeColor: Colors.amber,
          fillColor: WidgetStateProperty.all(isChecked? Colors.amber:Colors.white),
          checkColor: Colors.black,
          side: BorderSide(color: Colors.grey),
          value: isChecked,
          onChanged: (val) {
            setState(() {
              isChecked = val!;
            });
          },
        ),
      ),
    );
  }
}
