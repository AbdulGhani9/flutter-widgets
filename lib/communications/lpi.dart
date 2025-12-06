import 'package:flutter/material.dart';

class LPI extends StatelessWidget {
  const LPI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: LinearProgressIndicator(
            minHeight: 8,
            valueColor: AlwaysStoppedAnimation<Color>(Colors.amber),
            backgroundColor: Colors.grey.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(8),
            value: 0.6,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add',
        onPressed: () {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Add')));
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
