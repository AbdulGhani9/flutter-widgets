import 'package:flutter/material.dart';

class AlertDialogPractice extends StatelessWidget {
  const AlertDialogPractice({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  title: Text(
                    "Are you sure!",
                    style: TextStyle(color: Colors.black),
                  ),
                  content: Text(
                    "May breach your data are your sure ",
                    style: TextStyle(color: Colors.black),
                  ),

                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text('Confirm'),
                    ),

                      TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text('Cancel'),
                    ),

                      TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text('Retry'),
                    ),

                      TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text('Confirm'),
                    ),
                  ],

                  
                  actionsPadding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  buttonPadding: const EdgeInsets.all(4),
                  actionsAlignment: MainAxisAlignment.spaceBetween,
                  actionsOverflowButtonSpacing: 8,

                  icon: Icon(Icons.warning, color: Colors.red, size: 35),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  backgroundColor: Colors.white,
                );
              },
            );
          },
          child: Text("Click"),
        ),
      ),
    );
  }
}
