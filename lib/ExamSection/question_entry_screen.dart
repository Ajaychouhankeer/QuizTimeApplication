import 'package:flutter/material.dart';
import 'generate_test_link_screen.dart';

class QuestionEntryScreen extends StatefulWidget {
  final String subject;
  final int totalQuestions;
  final int marksPerQuestion;

  QuestionEntryScreen({
    required this.subject,
    required this.totalQuestions,
    required this.marksPerQuestion,
  });

  @override
  _QuestionEntryScreenState createState() => _QuestionEntryScreenState();
}

class _QuestionEntryScreenState extends State<QuestionEntryScreen> {
  int currentQuestion = 0;
  List<Map<String, dynamic>> questions = [];

  final questionController = TextEditingController();
  final optionControllers = List.generate(4, (_) => TextEditingController());
  int? correctOptionIndex;

  void saveQuestion() {
    if (questionController.text.isEmpty ||
        optionControllers.any((c) => c.text.isEmpty) ||
        correctOptionIndex == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Fill all fields")));
      return;
    }

    questions.add({
      'question': questionController.text,
      'options': optionControllers.map((c) => c.text).toList(),
      'correctIndex': correctOptionIndex,
    });

    questionController.clear();
    optionControllers.forEach((c) => c.clear());
    correctOptionIndex = null;

    if (questions.length == widget.totalQuestions) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => GenerateTestLinkScreen(
            subject: widget.subject,
            questions: questions,
            marksPerQuestion: widget.marksPerQuestion,
          ),
        ),
      );
    } else {
      setState(() {
        currentQuestion++;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Enter Question ${currentQuestion + 1}')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: questionController,
              decoration: InputDecoration(labelText: 'Question'),
            ),
            SizedBox(height: 16),
            ...List.generate(4, (index) {
              return RadioListTile<int>(
                value: index,
                groupValue: correctOptionIndex,
                onChanged: (val) {
                  setState(() {
                    correctOptionIndex = val;
                  });
                },
                title: TextField(
                  controller: optionControllers[index],
                  decoration: InputDecoration(labelText: 'Option ${index + 1}'),
                ),
                secondary: Icon(Icons.check_circle, color: Colors.green),
              );
            }),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: saveQuestion,
              child: Text(currentQuestion == widget.totalQuestions - 1 ? 'Finish & Generate Link' : 'Save & Next'),
            ),
          ],
        ),
      ),
    );
  }
}
