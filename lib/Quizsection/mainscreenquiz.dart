import 'package:flutter/material.dart';
import 'package:quiztime_application/Quizsection/welcome_screen.dart';



class QuizApp extends StatelessWidget {
  const QuizApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quiz App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto',
      ),
      home: const WelcomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Subject data class
class Subject {
  final String name;
  final Color color;
  final IconData icon;
  final List<Map<String, dynamic>> questions;

  Subject({
    required this.name,
    required this.color,
    required this.icon,
    required this.questions,
  });
}