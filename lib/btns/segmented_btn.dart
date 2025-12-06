import 'package:flutter/material.dart';

class SegmentedButtonExample extends StatefulWidget {
  const SegmentedButtonExample({super.key});

  @override
  State<SegmentedButtonExample> createState() => _SegmentedButtonExampleState();
}

class _SegmentedButtonExampleState extends State<SegmentedButtonExample> {
  // Current selected value
  String _selectedView = 'Day';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SegmentedButton Example")),
      body: Center(
        child: SegmentedButton<String>(
          segments: const <ButtonSegment<String>>[
            ButtonSegment<String>(value: 'Day', label: Text('Day')),
            ButtonSegment<String>(value: 'Week', label: Text('Week')),
            ButtonSegment<String>(value: 'Month', label: Text('Month')),
          ],
          selected: <String>{_selectedView},
          onSelectionChanged: (Set<String> newSelection) {
            setState(() {
              _selectedView = newSelection.first;
            });
          },
        ),
      ),
    );
  }
}
