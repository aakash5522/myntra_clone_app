import 'package:flutter/material.dart';
import 'package:myntra_clone/screens/splash_screen.dart';

void main() {
  runApp(const MyntraApp());
}

class MyntraApp extends StatelessWidget {
  const MyntraApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Myntra Clone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.pink,
      ),
      home: const SplashScreen(),
    );
  }
}
