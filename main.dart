import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NotificationPage(),
    );
  }
}

class NotificationPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFDD0), // Cream background
      body: SafeArea(
        child: Stack(
          children: [
            // Green leaf decorations (now in the background)
            Positioned(
              top: 40,
              left: 20,
              child: Image.asset("assets/images/leaf.webp", height: 40),
            ),
            Positioned(
              top: 150,
              right: 30,
              child: Image.asset("assets/images/leaf.webp", height: 50),
            ),
            Positioned(
              bottom: 100,
              left: 40,
              child: Image.asset("assets/images/leaf.webp", height: 45),
            ),
            Positioned(
              bottom: 50,
              right: 20,
              child: Image.asset("assets/images/leaf.webp", height: 35),
            ),

            // Main content (centered - this will now appear *over* the leaves)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Title
                    Text(
                      "Get important updates\non discounts, sale & crop advisory",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),

                    SizedBox(height: 40),

                    // "Allow Notifications" button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          padding: EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {
                          // handle allow notification
                        },
                        child: Text(
                          "Allow Notifications",
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                      ),
                    ),

                    SizedBox(height: 15),

                    // "Not Now" button
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 15),
                          side: BorderSide(color: Colors.green),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {
                          // handle not now
                        },
                        child: Text(
                          "Not Now",
                          style: TextStyle(fontSize: 16, color: Colors.green),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
