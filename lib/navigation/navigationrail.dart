import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: NavigationRailExample(),
  ));
}

class NavigationRailExample extends StatefulWidget {
  const NavigationRailExample({super.key});

  @override
  State<NavigationRailExample> createState() => _NavigationRailExampleState();
}

class _NavigationRailExampleState extends State<NavigationRailExample> {
  int selectedIndex = 0;

  final pages = [
    'Home Page',
    'Search Page',
    'Settings Page',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // 🧭 NavigationRail
          NavigationRail(
            selectedIndex: selectedIndex,
            onDestinationSelected: (index) {
              setState(() {
                selectedIndex = index;
              });
            },

            backgroundColor: Colors.grey.shade100,
            elevation: 5,
            extended: false, // true → labels always visible
            minWidth: 60,

            // 👤 Top Widget (Leading)
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                radius: 20,
                child: Icon(Icons.person),
              ),
            ),

            // ⚙️ Bottom Widget (Trailing)
            trailing: Padding(
              padding: const EdgeInsets.only(bottom: 20.0),
              child: IconButton(
                icon: Icon(Icons.logout),
                onPressed: () {},
              ),
            ),

            labelType: NavigationRailLabelType.selected,
            useIndicator: true,
            indicatorColor: Colors.blue.shade100,

            destinations: [
              NavigationRailDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: Text("Home"),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.search),
                selectedIcon: Icon(Icons.search_rounded),
                label: Text("Search"),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.settings_outlined),
                selectedIcon: Icon(Icons.settings),
                label: Text("Settings"),
              ),
            ],
          ),

          // 📱 Screen Space (Main Content)
          Expanded(
            child: Center(
              child: Text(
                pages[selectedIndex],
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
            ),
          )
        ],
      ),
    );
  }
}
