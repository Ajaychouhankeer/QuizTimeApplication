import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quiztime_application/Quizsection/quiz_screen.dart';
import 'package:quiztime_application/Quizsection/result_screen.dart';

class Newcarddesign extends StatelessWidget {
  const Newcarddesign({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Color(0xFF9CE5E7), // Light blue background color like screenshot
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),
              // Header with "Select Your Subject" text
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.symmetric(vertical: 15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Center(
                  child: Text(
                    'Select Your Subject',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // List of subjects
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    _buildSubjectCardNew(
                      context,
                      'science',
                      'Science',
                      'assets/Images/science.png',
                      Colors.white,
                        scienceQuestions, // Replace with your science questions
                    ),
                    const SizedBox(height: 20),
                    _buildSubjectCardNew(
                      context,
                      'space',
                      'Space',
                      'assets/Images/Java.png', // Replace with space image
                      Colors.white,
                      spaceQuestions, // Replace with your space questions
                    ),
                    const SizedBox(height: 20),
                    _buildSubjectCardNew(
                      context,
                      'technology',
                      'Technology',
                      'assets/Images/JavaScript.png', // Replace with technology image
                      Colors.white,
                      technologyQuestions, // Replace with your technology questions
                    ),
                    const SizedBox(height: 20),
                    _buildSubjectCardNew(
                      context,
                      'earth',
                      'Earth',
                      'assets/Images/Ruby.png', // Replace with earth image
                      Colors.white,
                      EarthQuestions, // Replace with your earth questions
                    ),
                    const SizedBox(height: 20),
                    _buildSubjectCardNew(
                      context,
                      'computer',
                      'Computer',
                      'assets/Images/CPlus.png', // Replace with computer image
                      Colors.white,
                      computerQuestions, // Replace with your computer questions
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSubjectCardNew(
      BuildContext context,
      String subject,
      String subjectName,
      String imagePath,
      Color color,
      List<Map<String, dynamic>> questions,
      ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset(
                  imagePath,
                  height: 40,
                  width: 40,
                  fit: BoxFit.contain,
                ),
                const SizedBox(width: 15),
                Text(
                  subjectName,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Text(
              'Just Click on this button and play Quiz time',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 15),
            InkWell(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => QuizScreen(
                      subject: subject,
                      subjectName: subjectName,
                      subjectColor: Colors.teal,
                      questions: questions,
                    ),
                  ),
                );
              },
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  color: Color(0xFF46D0D9), // Teal color for button
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(width: 20),
                    const Text(
                      'GO',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsets.only(right: 20.0),
                      child: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: Colors.white,
                      size: 18,
                    ),
                    const SizedBox(width: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Keep the original method in case it's still used elsewhere
  Widget _buildSubjectCard(
      BuildContext context,
      String subject,
      String subjectName,
      String imagePath,
      Color color,
      List<Map<String, dynamic>> questions,
      ) {
    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => QuizScreen(
              subject: subject,
              subjectName: subjectName,
              subjectColor: color,
              questions: questions,
            ),
          ),
        );
      },
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [color.withOpacity(0.7), color],
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                imagePath,
                height: 60,
                width: 60,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 16),
              Text(
                subjectName,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}