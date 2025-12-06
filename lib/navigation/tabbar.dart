import 'package:flutter/material.dart';

class MyTabBarPage extends StatefulWidget {
  const MyTabBarPage({super.key});

  @override
  State<MyTabBarPage> createState() => _MyTabBarPageState();
}

class _MyTabBarPageState extends State<MyTabBarPage>
    with SingleTickerProviderStateMixin {
  
  late TabController _tabController;

  @override
  void initState() {
    super.initState();

    // 1) Controller initialize
    _tabController = TabController(
      length: 3, // total number of tabs
      vsync: this, // animation ke liye
    );
  }

  @override
  void dispose() {
    // 3) Memory leak avoid
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Manual TabController"),
        
        // 2) TabBar attach controller
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.home), text: "Home"),
            Tab(icon: Icon(Icons.person), text: "Profile"),
            Tab(icon: Icon(Icons.settings), text: "Settings"),
          ],
        ),
      ),

      // 2) TabBarView bhi same controller use karega
      body: TabBarView(
        controller: _tabController,
        children: const [
          Center(child: Text("Home Screen")),
          Center(child: Text("Profile Screen")),
          Center(child: Text("Settings Screen")),
        ],
      ),
    );
  }
}
