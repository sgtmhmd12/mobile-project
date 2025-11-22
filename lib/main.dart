import 'package:flutter/material.dart';
import 'home.dart';

void main() => runApp(const ElectronicsApp());

class ElectronicsApp extends StatelessWidget {
  const ElectronicsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Electronic Tools',
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}
