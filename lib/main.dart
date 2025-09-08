import 'package:flutter/material.dart';
import 'package:hasanbaba/splash_screen.dart';

void main() {
  runApp(FoodgoApp());
}

class FoodgoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Foodgo',
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
