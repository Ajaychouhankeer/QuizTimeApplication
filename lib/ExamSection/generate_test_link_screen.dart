import 'package:flutter/material.dart';
import 'dart:math';

class GenerateTestLinkScreen extends StatelessWidget {
  final String subject;
  final List<Map<String, dynamic>> questions;
  final int marksPerQuestion;

  GenerateTestLinkScreen({
    required this.subject,
    required this.questions,
    required this.marksPerQuestion,
  });

  String generateRandomCode() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890';
    Random rnd = Random();
    return String.fromCharCodes(Iterable.generate(
      6,
          (_) => chars.codeUnitAt(rnd.nextInt(chars.length)),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final testCode = generateRandomCode();

    // Normally here you'd save the test to a database using the testCode as the key

    return Scaffold(
      appBar: AppBar(title: Text('Test Link Generated')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Test Created Successfully!', style: TextStyle(fontSize: 20)),
            SizedBox(height: 20),
            Text('Subject: $subject'),
            Text('Total Questions: ${questions.length}'),
            Text('Marks per Question: $marksPerQuestion'),
            SizedBox(height: 20),
            Text('Test Link Code:', style: TextStyle(fontSize: 18)),
            SelectableText(testCode, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            Text('Share this code with students to let them take the test.'),
          ],
        ),
      ),
    );
  }
}
