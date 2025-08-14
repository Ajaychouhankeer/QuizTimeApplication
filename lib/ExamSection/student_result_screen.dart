import 'package:flutter/material.dart';

class StudentResultScreen extends StatelessWidget {
  final String name;
  final String rollNo;
  final int totalQuestions;
  final int correctAnswers;

  StudentResultScreen({
    required this.name,
    required this.rollNo,
    required this.totalQuestions,
    required this.correctAnswers,
  });

  @override
  Widget build(BuildContext context) {
    double score = (correctAnswers / totalQuestions) * 100;

    return Scaffold(
      appBar: AppBar(title: Text('Your Result')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Result Summary', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            Text('Name: $name'),
            Text('Roll No: $rollNo'),
            Text('Total Questions: $totalQuestions'),
            Text('Correct Answers: $correctAnswers'),
            SizedBox(height: 20),
            Text('Score: ${score.toStringAsFixed(2)}%', style: TextStyle(fontSize: 24, color: Colors.green)),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
}
