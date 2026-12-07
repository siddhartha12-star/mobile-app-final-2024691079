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
      title: "Sidd's Kitchen",
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: const Color(0xFFFFF8EE),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Sidd's Kitchen"),
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
        ),
        body: const Center(
          child: Text(
            'Welcome to Sidd\'s Kitchen',
            style: TextStyle(fontSize: 24),
          ),
        ),
      ),
    );
  }
}