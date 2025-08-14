import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quiztime_application/Quizsection/quiz_screen.dart';
import 'package:quiztime_application/Quizsection/result_screen.dart';

import '../main_Screen.dart';

class WelcomeSportScreen extends StatelessWidget {
  const WelcomeSportScreen({Key? key}) : super(key: key);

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
                'Sports',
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
                        'cricket',
                        'Cricket',
                        'assets/Images/cricket.png',
                        Colors.green,
                        cricketQuestions,
                      ),

                      _buildSubjectCard(
                        context,
                        'hockey',
                        'Hockey',
                        'assets/Images/hocky.png',
                        Colors.blue,
                        hockeyQuestions,
                      ),
                      _buildSubjectCard(
                        context,
                        'football',
                        'Football',
                        'assets/Images/football.png',
                        Colors.deepPurple,
                        footballQuestions,
                      ),
                      _buildSubjectCard(
                        context,
                        'tennis',
                        'Tennis',
                        'assets/Images/tennis.png',
                        Colors.blue,
                        tennisQuestions,
                      ),
                      _buildSubjectCard(
                        context,
                        'chess',
                        'Chess',
                        'assets/Images/chess.png',
                        Colors.orange,
                        chessQuestions,
                      ),
                      _buildSubjectCard(
                        context,
                        'carrom',
                        'Carrom',
                        'assets/Images/carrom.png',
                        Colors.orange,
                        carromQuestions,
                      ),
                      _buildSubjectCard(
                        context,
                        'baseball',
                        'Baseball',
                        'assets/Images/baseball.png',
                        Colors.orange,
                        baseballQuestions,
                      ),
                      _buildSubjectCard(
                        context,
                        'volleyball',
                        'Volelyball',
                        'assets/Images/vollyball.png',
                        Colors.orange,
                        volleyballQuestions,
                      ),
                      _buildSubjectCard(
                        context,
                        'basketball',
                        'Basketball',
                        'assets/Images/basketball.png',
                        Colors.orange,
                        basketballQuestions,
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