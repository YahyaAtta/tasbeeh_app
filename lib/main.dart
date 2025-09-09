import 'package:flutter/material.dart';
import 'package:tasbeeh_app/home.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tasbeeh App',
      home: const Home(),
      theme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          fontFamily: 'ExpoArabic-SemiBold'),
    );
  }
}
