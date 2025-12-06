import 'package:flutter/material.dart';

class BottomSheetPractice extends StatefulWidget {
  const BottomSheetPractice({super.key});

  @override
  State<BottomSheetPractice> createState() => _BottomSheetPracticeState();
}

class _BottomSheetPracticeState extends State<BottomSheetPractice> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            showModalBottomSheet(
              enableDrag: true,
              showDragHandle: true,
              context: context,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              backgroundColor: Colors.white,
              elevation: 10,

              builder: (context) {
                return ListView(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  children: [
                    ListTile(
                      leading: CircleAvatar(child: Icon(Icons.person)),
                      title: Text('First Item'),
                      subtitle: Text("This is first title"),
                      onTap: () {
                        Navigator.pop(context);
                      },
                    ),

                    ListTile(
                      leading: CircleAvatar(child: Icon(Icons.person)),
                      title: Text('Second Item'),
                      subtitle: Text("This is second title"),
                      onTap: () {
                        Navigator.pop(context);
                      },
                    ),

                    ListTile(
                      leading: CircleAvatar(child: Icon(Icons.person)),
                      title: Text('Third Item'),
                      subtitle: Text("This is third title"),
                      onTap: () {
                        Navigator.pop(context);
                      },
                    ),

                    ListTile(
                      leading: CircleAvatar(child: Icon(Icons.person)),
                      title: Text('Fourth Item'),
                      subtitle: Text("This is fourth title"),
                      onTap: () {
                        Navigator.pop(context);
                      },
                    ),

                    ListTile(
                      leading: CircleAvatar(child: Icon(Icons.person)),
                      title: Text('Fifth Item'),
                      subtitle: Text("This is fifth title"),
                      onTap: () {
                        Navigator.pop(context);
                      },
                    ),
                  ],
                );
              },
            );
          },
          child: Text('Bottom Sheet'),
        ),
      ),
    );
  }
}
