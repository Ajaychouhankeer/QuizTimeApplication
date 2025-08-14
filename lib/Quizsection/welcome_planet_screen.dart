import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quiztime_application/Quizsection/quiz_screen.dart';
import 'package:quiztime_application/Quizsection/result_screen.dart';

import '../main_Screen.dart';

class WelcomePlanetScreen extends StatelessWidget {
  const WelcomePlanetScreen({Key? key}) : super(key: key);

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
                'Planet',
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
                        'earth',
                        'Earth',
                        'assets/Images/earth.png',
                        Colors.green,
                        earthQuestions,
                      ),

                      _buildSubjectCard(
                        context,
                        'sun',
                        'Sun',
                        'assets/Images/sun (1).png',
                        Colors.blue,
                        sunQuestions,
                      ),
                      _buildSubjectCard(
                        context,
                        'jupiter',
                        'Jupiter',
                        'assets/Images/jupiter.png',
                        Colors.deepPurple,
                        jupiterQuestions,
                      ),
                      _buildSubjectCard(
                        context,
                        'mars',
                        'Mars',
                        'assets/Images/mars.png',
                        Colors.blue,
                        marsQuestions,
                      ),
                      _buildSubjectCard(
                        context,
                        'saturn',
                        'Saturn',
                        'assets/Images/saturn (1).png',
                        Colors.orange,
                        saturnQuestions,
                      ),
                      _buildSubjectCard(
                        context,
                        'mercury',
                        'Mercury',
                        'assets/Images/mercury.png',
                        Colors.amber,
                       mercuryQuestions,
                      ),
                      _buildSubjectCard(
                        context,
                        'moon',
                        'Moon',
                        'assets/Images/moon.png',
                        Colors.purple,
                       moonQuestions,
                      ),
                      _buildSubjectCard(
                        context,
                        'uranus',
                        'Uranus',
                        'assets/Images/uranus.png',
                        Colors.greenAccent,
                        uranusQuestions,
                      ),
                      _buildSubjectCard(
                        context,
                        'neptune',
                        'Neptune',
                        'assets/Images/naptune.png',
                        Colors.red,
                        neptuneQuestions,
                      ),
                      _buildSubjectCard(
                        context,
                        'pluto',
                        'Pluto',
                        'assets/Images/pluto.png',
                        Colors.orange,
                        plutoQuestions,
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