import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MyDrawerApp(),
  ));
}

class MyDrawerApp extends StatefulWidget {
  const MyDrawerApp({super.key});

  @override
  State<MyDrawerApp> createState() => _MyDrawerAppState();
}

class _MyDrawerAppState extends State<MyDrawerApp> {
  int selectedIndex = 0;

  final List<String> pages = [
    'Home Page',
    'Settings Page',
    'Profile Page',
    'Logout Page'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(pages[selectedIndex]),
        backgroundColor: Colors.blue,
      ),

      // 🧭 Navigation Drawer
      drawer: Drawer(
        child: Column(
          children: [
            // 👤 Drawer Header
            UserAccountsDrawerHeader(
              accountName: Text('Sheikh Ghani'),
              accountEmail: Text('sheikhghani@example.com'),
              currentAccountPicture: CircleAvatar(
                backgroundImage: AssetImage('assets/profile.jpg'), // apka image
                // Agar image nahi hai tou placeholder lagao:
                // child: Icon(Icons.person, size: 40),
              ),
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
            ),

            // 📋 Drawer Items
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Home'),
              selected: selectedIndex == 0,
              onTap: () {
                setState(() {
                  selectedIndex = 0;
                });
                Navigator.pop(context); // Drawer close
              },
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Settings'),
              selected: selectedIndex == 1,
              onTap: () {
                setState(() {
                  selectedIndex = 1;
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text('Profile'),
              selected: selectedIndex == 2,
              onTap: () {
                setState(() {
                  selectedIndex = 2;
                });
                Navigator.pop(context);
              },
            ),
            Divider(), // separator line

            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Logout'),
              selected: selectedIndex == 3,
              onTap: () {
                setState(() {
                  selectedIndex = 3;
                });
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),

      // 📱 Body changes according to selected menu
      body: Center(
        child: Text(
          pages[selectedIndex],
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
