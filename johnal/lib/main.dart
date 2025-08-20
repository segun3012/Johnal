import 'package:flutter/material.dart';

void main() {
  runApp(const JohnalApp());
}

class JohnalApp extends StatefulWidget {
  const JohnalApp({super.key});

  @override
  State<JohnalApp> createState() => _JohnalAppState();
}

class _JohnalAppState extends State<JohnalApp> {
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Johnal',
      theme: ThemeData(
        brightness: darkMode ? Brightness.dark : Brightness.light,
        primarySwatch: Colors.deepPurple,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Johnal – Track Habits, Journal & Grow"),
          actions: [
            IconButton(
              icon: Icon(darkMode ? Icons.dark_mode : Icons.light_mode),
              onPressed: () {
                setState(() {
                  darkMode = !darkMode;
                });
              },
            )
          ],
        ),
        body: const Center(child: Text("Welcome to Johnal!")),
      ),
    );
  }
}
