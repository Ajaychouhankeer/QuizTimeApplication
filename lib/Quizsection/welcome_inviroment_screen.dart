import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quiztime_application/Quizsection/quiz_screen.dart';
import 'package:quiztime_application/Quizsection/result_screen.dart';

import '../main_Screen.dart';

class WelcomeInviromentScreen extends StatelessWidget {
  const WelcomeInviromentScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade200,
        leading: GestureDetector(
            onTap: ()=>{
              Navigator.push(context, MaterialPageRoute(
                builder: (context) => MainScreen(),))

            },
            child: Image(image: AssetImage("assets/Images/homescreen.png"),)),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue.shade200, Colors.blue.shade700],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 40),
              const Text(
                'Inviroment',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Select a Subject',
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 40),

              //horizontal row


              //horizontal row


              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    children: [
                      _buildSubjectCard(
                        context,
                        'human',
                        'Human',
                        'assets/Images/human.png',
                        Colors.green,
                        humanQuestions,
                      ),

                      _buildSubjectCard(
                        context,
                        'animal',
                        'Animal',
                        'assets/Images/animals.png',
                        Colors.blue,
                        animalQuestions,
                      ),
                      _buildSubjectCard(
                        context,
                        'birds',
                        'Birds',
                        'assets/Images/bird.png',
                        Colors.deepPurple,
                        birdsQuestions,
                      ),
                      _buildSubjectCard(
                        context,
                        'tree',
                        'Tree',
                        'assets/Images/tree.png',
                        Colors.blue,
                        treeQuestions,
                      ),
                      _buildSubjectCard(
                        context,
                        'forest',
                        'Forest',
                        'assets/Images/forest.png',
                        Colors.orange,
                       forestQuestions,
                      ),
                      _buildSubjectCard(
                        context,
                        'river',
                        'River',
                        'assets/Images/river.png',
                        Colors.orange,
                        riverQuestions,
                      ),
                      _buildSubjectCard(
                        context,
                        'nature',
                        'Nature',
                        'assets/Images/forest.png',
                        Colors.orange,
                        natureQuestions,
                      ),


                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }




  /// ✅ Corrected with **positional parameters**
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