import 'package:flutter/material.dart';
import 'student_result_screen.dart';

class StudentTestScreen extends StatefulWidget {
  final String studentName;
  final String rollNo;
  final String testCode;

  StudentTestScreen({
    required this.studentName,
    required this.rollNo,
    required this.testCode,
  });

  @override
  _StudentTestScreenState createState() => _StudentTestScreenState();
}

class _StudentTestScreenState extends State<StudentTestScreen> {
  List<Map<String, dynamic>> testData = []; // This should come from backend
  Map<int, int> selectedAnswers = {};

  @override
  void initState() {
    super.initState();
    loadTestData(widget.testCode);
  }

  void loadTestData(String code) {
    // Dummy test data. In real case, fetch from backend using code.
    testData = [
      {
        'question': 'What is the capital of India?',
        'options': ['Delhi', 'Mumbai', 'Kolkata', 'Chennai'],
        'correctIndex': 0,
      },
      {
        'question': '2 + 2 = ?',
        'options': ['3', '4', '5', '6'],
        'correctIndex': 1,
      },
    ];
    setState(() {});
  }

  void submitTest() {
    int correctCount = 0;

    for (int i = 0; i < testData.length; i++) {
      if (selectedAnswers[i] == testData[i]['correctIndex']) {
        correctCount++;
      }
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => StudentResultScreen(
          name: widget.studentName,
          rollNo: widget.rollNo,
          totalQuestions: testData.length,
          correctAnswers: correctCount,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (testData.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text("Loading Test")),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text('Test')),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: testData.length,
        itemBuilder: (context, index) {
          final question = testData[index];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Q${index + 1}. ${question['question']}', style: TextStyle(fontSize: 18)),
              ...List.generate(question['options'].length, (optIndex) {
                return RadioListTile<int>(
                  title: Text(question['options'][optIndex]),
                  value: optIndex,
                  groupValue: selectedAnswers[index],
                  onChanged: (value) {
                    setState(() {
                      selectedAnswers[index] = value!;
                    });
                  },
                );
              }),
              Divider(),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: selectedAnswers.length == testData.length ? submitTest : null,
        label: Text('Submit'),
        icon: Icon(Icons.check),
      ),
    );
  }
}
