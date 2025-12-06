import 'package:flutter/material.dart';

class ElevatedbtnWidget extends StatelessWidget {
  const ElevatedbtnWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text("Elevated Btn")),
      body: Center(
        child: SizedBox(
          width: 200,
          height: 50,
          child: ElevatedButton(
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.pressed)) {
                  return Colors.lightGreen;
                } else if (states.contains(WidgetState.hovered)) {
                  return Colors.green;
                } else {
                  return Colors.grey;
                }
              }),
            ),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Clicked")),
              );
            },
            onLongPress: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("On long press detected")),
              );
            },
            child: const Text("Elevated Btn"),
          ),
        ),
      ),
    );
  }
}
