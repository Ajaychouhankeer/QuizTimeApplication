import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quiztime_application/ExamSection/ExamRoomApp.dart';
import 'package:quiztime_application/Quizsection/quiz_screen.dart';
import 'package:quiztime_application/Quizsection/result_screen.dart';





import 'package:flutter/material.dart';
import '../main_Screen.dart';
import '../subjects_rows_sections.dart';
import 'quiz_screen.dart';


class WelcomeProgramingScreen extends StatelessWidget {
  const WelcomeProgramingScreen({Key? key}) : super(key: key);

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
                'Programming',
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
                          'java',
                          'Java',
                          'assets/Images/Java.png',
                          Colors.green,
                          javaQuestions,
                        ),

                      _buildSubjectCard(
                          context,
                          'python',
                          'Python',
                          'assets/Images/Python.png',
                          Colors.blue,
                          pythonQuestions,
                        ),
                          _buildSubjectCard(
                          context,
                          'html',
                          'Html',
                          'assets/Images/Html.png',
                          Colors.deepPurple,
                          htmlQuestions,
                        ),
                         _buildSubjectCard(
                          context,
                          'css',
                          'Css',
                          'assets/Images/CssLogo.png',
                          Colors.red,
                          cssQuestions,
                        ),
                       _buildSubjectCard(
                          context,
                          'react',
                          'React',
                          'assets/Images/React.png',
                          Colors.orange,
                          reactQuestions,
                        ),
                       _buildSubjectCard(
                          context,
                          'javascript',
                          'Javascript',
                          'assets/Images/JavaScript.png',
                          Colors.amberAccent,
                          javascriptQuestions,
                        ),
                      _buildSubjectCard(
                          context,
                          'c++',
                          'C++',
                          'assets/Images/CPlus.png',
                          Colors.pink,
                          cppQuestions,
                        ),
                       _buildSubjectCard(
                          context,
                          'c',
                          'C',
                          'assets/Images/C.png',
                          Colors.red,
                          cQuestions,
                        ),
                       _buildSubjectCard(
                          context,
                          'ruby on Rails',
                          'Ruby on Rails',
                          'assets/Images/Ruby.png',
                          Colors.yellow,
                          rubyOnRailsQuestions,
                        ),
                       _buildSubjectCard(
                          context,
                          'mysql Db',
                          'Mysql Db',
                          'assets/Images/mysql.png',
                          Colors.purple,
                          mysqlDbQuestions,
                        ),

                       _buildSubjectCard(
                          context,
                          'swift',
                          'Swift',
                          'assets/Images/Swift.png',
                          Colors.greenAccent,
                          swiftQuestions,
                        ),

                       _buildSubjectCard(
                          context,
                          'dart',
                          'Dart',
                          'assets/Images/flutter.png',
                          Colors.deepOrangeAccent,
                          dartQuestions,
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