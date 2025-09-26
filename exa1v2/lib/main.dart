import 'package:flutter/material.dart';
import 'package:exa1v2/widget/pantalla1.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Pantalla1(),
    ); // MaterialApp
  }
}