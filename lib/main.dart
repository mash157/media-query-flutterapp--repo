import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
      ),
      home: const HomeApp(),
    );
  }
}

class HomeApp extends StatelessWidget {
  const HomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Getting screen dimensions using MediaQuery
    final mq = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Text('MediaQuery Demo'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      // Using a Center/SizedBox to ensure the Stack fills the screen
      body: Stack(
        children: [
          // Top Left (Blue)
          Positioned(
            top: mq.height * .2, // 20% from top
            left: 50, // 50 from left
            child: Container(width: 80, height: 100, color: Colors.blue),
          ),

          // Top left (Red)
          Positioned(
            top: mq.height * .4, // 40% from top
            left: 50, // 50 from left
            child: Container(width: 80, height: 100, color: Colors.red),
          ),

          // Top Right (Green)
          Positioned(
            top: mq.height * .55, // 55% from top
            left: 50, // 50 from left
            child: Container(width: 80, height: 100, color: Colors.green),
          ),

          // Middle Right (Amber)
          Positioned(
            top: mq.height * .75, // 75% from top
            left: 50, // 50 from left
            child: Container(width: 80, height: 100, color: Colors.amber),
          ),
        ],
      ),
    );
  }
}
