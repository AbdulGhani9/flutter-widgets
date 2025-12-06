import 'package:flutter/material.dart';



class CardPractice extends StatelessWidget {
  const CardPractice({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Full Card Example")),
        body: Center(
          child: Card(
            // 1️⃣ Background color
            color: Colors.lightBlue[50],
            
            // 2️⃣ Shadow depth
            elevation: 8,
            
            // 3️⃣ Rounded corners aur shape
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(color: Colors.blue, width: 2),
            ),
            
            // 4️⃣ Card ke around spacing
            margin: EdgeInsets.all(15),
            
            // 5️⃣ Clipping behavior (important for rounded images inside card)
            clipBehavior: Clip.antiAlias,
            
            // 6️⃣ Content of the card
            child: Column(
              mainAxisSize: MainAxisSize.min, // card height content ke hisaab se
              children: [
                
                // Image at the top
                Image.network(
                  'https://picsum.photos/400/200',
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                
                // Padding ke saath text content
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Beautiful Landscape",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[900],
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Ye card widget ka full example hai jisme hum sari properties use kar rahe hain. Flutter me card ko design karna simple aur flexible hai.",
                        style: TextStyle(fontSize: 16, color: Colors.blue[700]),
                      ),
                    ],
                  ),
                ),
                
                // Button row
                OverflowBar(
                  alignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      child: Text("SHARE"),
                      onPressed: () {},
                    ),
                    ElevatedButton(
                      child: Text("EXPLORE"),
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
