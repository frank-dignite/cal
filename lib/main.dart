import 'package:cal/demo.dart';
import 'package:cal/user_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 154, 139, 179),
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: Demo(),
    );
  }
}
