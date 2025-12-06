import 'package:flutter/material.dart';

class FabExample extends StatefulWidget {
  const FabExample({super.key});

  @override
  State<FabExample> createState() => _FabExampleState();
}

class _FabExampleState extends State<FabExample> {
  bool enabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FAB Example')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => setState(() => enabled = !enabled),
          child: Text(enabled ? 'Disable FAB' : 'Enable FAB'),
        ),
      ),

      // Single circular FAB
      // floatingActionButton: FloatingActionButton(
      //   heroTag: 'primary-fab', // give a tag if you may have multiple FABs
      //   onPressed: enabled
      //       ? () {
      //           ScaffoldMessenger.of(context).showSnackBar(
      //             const SnackBar(content: Text('FAB pressed')),
      //           );
      //         }
      //       : null, // null => disabled
      //   tooltip: enabled ? 'Create' : 'Disabled',
      //   backgroundColor: enabled ? null : Colors.grey.shade400,
      //   child: const Icon(Icons.add),
      // ),

      // // Example of extended FAB (text + icon)
      // floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      // // To show Extended FAB instead, you could swap the above with:
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'extended-fab',
        backgroundColor: Colors.black,
        onPressed: enabled ? () {} : null,
        label: Text('Create',style: TextStyle(color: Colors.white),),
        icon: Icon(Icons.add, color: Colors.white,),
      ),
    );
  }
}
