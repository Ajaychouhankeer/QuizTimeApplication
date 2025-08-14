import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quiztime_application/Quizsection/result_screen.dart';
//import 'package:quiztime_application/Quizsection/result_screen.dart';


class QuizScreen extends StatefulWidget {
  final String subject;
  final String subjectName;
  final Color subjectColor;
  final List<Map<String, dynamic>> questions;


  const QuizScreen({
    required this.subject,
    required this.subjectName,
    required this.subjectColor,
    required this.questions,
    Key? key,
  }) : super(key: key);

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _answered = false;
  int? _selectedOptionIndex;

  void _checkAnswer(int selectedIndex) {
    if (_answered) return; // Prevent multiple selections

    setState(() {
      _selectedOptionIndex = selectedIndex;
      _answered = true;

      if (selectedIndex == widget.questions[_currentQuestionIndex]['correctIndex']) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < widget.questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _answered = false;
        _selectedOptionIndex = null;
      });
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => ResultScreen(
            score: _score,
            totalQuestions: widget.questions.length,
            subjectName: widget.subjectName,
            subjectColor: widget.subjectColor,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.subjectName} Quiz'),
        centerTitle: true,
        backgroundColor: widget.subjectColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LinearProgressIndicator(
              value: (_currentQuestionIndex + 1) / widget.questions.length,
              backgroundColor: Colors.grey.shade300,
              valueColor: AlwaysStoppedAnimation<Color>(widget.subjectColor),
              minHeight: 10,
            ),
            const SizedBox(height: 10),
            Text(
              'Question ${_currentQuestionIndex + 1}/${widget.questions.length}',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              widget.questions[_currentQuestionIndex]['question'],
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            ..._buildOptions(),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: widget.subjectColor,
                padding: const EdgeInsets.symmetric(vertical: 15),
                textStyle: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: _answered ? _nextQuestion : null,
              child: Text(_currentQuestionIndex < widget.questions.length - 1 ? 'Next' : 'Finish'),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildOptions() {
    final options = widget.questions[_currentQuestionIndex]['options'] as List<String>;
    final correctIndex = widget.questions[_currentQuestionIndex]['correctIndex'] as int;

    return List.generate(options.length, (index) {
      final bool isCorrect = index == correctIndex;
      final bool isSelected = _selectedOptionIndex == index;

      // Determine border color based on answer state
      Color borderColor = Colors.grey;
      if (_answered) {
        if (isCorrect) {
          borderColor = Colors.green;
        } else if (isSelected) {
          borderColor = Colors.red;
        }
      }

      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: InkWell(
          onTap: () => _checkAnswer(index),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(
                color: borderColor,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(10),
              color: Colors.white,
            ),
            child: Row(
              children: [
                if (_answered)
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isCorrect ? Colors.green : (isSelected ? Colors.red : Colors.transparent),
                      border: Border.all(
                        color: isCorrect ? Colors.green : (isSelected ? Colors.red : Colors.transparent),
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        isCorrect ? Icons.check : Icons.close,
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                if (_answered)
                  const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    options[index],
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: isSelected || (isCorrect && _answered) ? FontWeight.bold : FontWeight.normal,
                      color: _answered && (isSelected || isCorrect) ? (isCorrect ? Colors.green : Colors.red) : Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
