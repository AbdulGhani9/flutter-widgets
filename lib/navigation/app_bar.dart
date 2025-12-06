// import 'package:flutter/material.dart';

// class AppBarPractice extends StatefulWidget {
//   const AppBarPractice({super.key});

//   @override
//   State<AppBarPractice> createState() => _AppBarPracticeState();
// }

// class _AppBarPracticeState extends State<AppBarPractice> {
//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       length: 3,
//       child: Scaffold(
//         appBar: AppBar(
//           key: const ValueKey("AppBarKey"),
//           title: const Text("AppBar"),
//           actions: const [Icon(Icons.settings)],
//           backgroundColor: Colors.black,
//           foregroundColor: Colors.white,
//           centerTitle: true,
//           leading: const Icon(Icons.arrow_back),
//           actionsPadding: const EdgeInsets.symmetric(horizontal: 10),
//           flexibleSpace: Image.network(
//             "https://plus.unsplash.com/premium_photo-1692640261941-bda4bcb52e1c?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHw3fHx8ZW58MHx8fHx8&auto=format&fit=crop&q=60&w=600",
//             fit: BoxFit.cover,
//           ),
//           bottom: const TabBar(
//             indicatorColor: Colors.white,
//             tabs: [
//               Tab(text: "Home"),
//               Tab(text: "Status"),
//               Tab(text: "Calls"),
//             ],
//           ),
//           elevation: 6.0,
//           scrolledUnderElevation: 12.0,
//           notificationPredicate: (notification) => true,
//           shape: const RoundedRectangleBorder(
//             borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
//           ),
//           clipBehavior: Clip.hardEdge,
//         ),
//         body: Column(
//           children: [
//             SizedBox(
//               height: 100,
//               child: ListView.builder(
//                 scrollDirection: Axis.horizontal,
//                 itemCount: 20,
//                 itemBuilder: (context, index) => Container(
//                   width: 100,
//                   color: Colors.primaries[index % Colors.primaries.length],
//                   margin: const EdgeInsets.all(5),
//                 ),
//               ),
//             ),
//             const Expanded(
//               child: TabBarView(
//                 children: [
//                   Center(child: Text("Home Content")),
//                   Center(child: Text("Status Content")),
//                   Center(child: Text("Calls Content")),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';

class AppBarNotificationExample extends StatefulWidget {
  const AppBarNotificationExample({super.key});

  @override
  State<AppBarNotificationExample> createState() => _AppBarNotificationExampleState();
}

class _AppBarNotificationExampleState extends State<AppBarNotificationExample> {
  bool isScrolled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isScrolled ? "Scrolled Down 👇" : "Scroll Up 👆"),
        centerTitle: true,
        backgroundColor: isScrolled ? Colors.red : Colors.blue,
        elevation: isScrolled ? 10 : 2,
        scrolledUnderElevation: 10, // visible when scrolled under
        notificationPredicate: (ScrollNotification notification) {
          // ye har scroll par trigger hota hai
          if (notification.metrics.axis == Axis.vertical) {
            // agar vertical scroll ho rahi ho
            if (notification.metrics.pixels > 10 && !isScrolled) {
              setState(() => isScrolled = true);
            } else if (notification.metrics.pixels <= 10 && isScrolled) {
              setState(() => isScrolled = false);
            }
          }
          return true; // allow AppBar to receive the notification
        },
      ),
      body: ListView.builder(
        itemCount: 30,
        itemBuilder: (context, index) => ListTile(
          title: Text("Item $index"),
        ),
      ),
    );
  }
}
