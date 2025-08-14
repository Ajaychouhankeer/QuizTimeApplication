import 'package:flutter/cupertino.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:quiztime_application/ExamSection/ExamRoomApp.dart';
import 'package:quiztime_application/Quizsection/wecome_sports_screen.dart';
import 'package:quiztime_application/Quizsection/welcome_inviroment_screen.dart';
import 'package:quiztime_application/Quizsection/welcome_programing_screen.dart';



import 'Quizsection/NewCardDesign.dart';
import 'Quizsection/Welcome_fun_screen.dart';
import 'Quizsection/mainscreenquiz.dart';

import 'Quizsection/quiz_screen.dart';
import 'Quizsection/result_screen.dart';
import 'Quizsection/welcome_planet_screen.dart';
import 'Quizsection/welcome_screen.dart';
import 'buttomnavigation_bar.dart';
import 'subjects_rows_sections.dart';
import 'main_Screen.dart';








class HomeScreen extends StatelessWidget {
  get floatingActionButton => null;

  get mathQuestions => null;








  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Stack(
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Container(
                decoration: BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage("assets/Images/bgImage.jpeg"),
                        fit: BoxFit.cover)

                ),

                //color: Color(0xFFa9d2fe),
                child: Column(
                  children: [



                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: GestureDetector(
                        onTap: ()=>{
                        Navigator.push(context, MaterialPageRoute(
                        builder: (context) => Newcarddesign(),))
                        },
                        child: Card(
                          child: Container(
                            height: 200,
                            width: 600,
                            color: Colors.teal,
                            child: Row(
                              children: [
                                Padding(
                                  //padding: const EdgeInsets.all(10.0),
                                  padding: const EdgeInsets.only(
                                      top: 40.0, left: 25.0),
                                  child: Column(
                                    children: [
                                      Text("Let's", style: TextStyle(
                                          fontSize: 25, color: Colors.white)),
                                      Text("Play", style: TextStyle(fontSize: 25,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white)),
                                      Text("Together", style: TextStyle(
                                          fontSize: 25, color: Colors.white)),
                                    ],
                                  ),
                                ),
                                SizedBox(width: 110,),
                                Image.asset(
                                  "assets/Images/trophy.png", width: 150,),
                              ],
                            ),
                          ),
                        ),
                      ),

                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Center(
                        child: Text(
                          'Subject Categories',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20,),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 15),
                        child: Text("General", style: TextStyle(fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),
                      ),
                    ),
                    Align(
                      alignment: Alignment.topRight,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 20),
                        child: GestureDetector(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(
                                builder: (context) => QuizApp(),));
                            },

                            child: Text("More", style: TextStyle(fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Colors.white))),
                      ),

                    ),




                    SizedBox(height: 20,),
                    horizontalSubjectRow(context),
                    SizedBox(height: 20,),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 15),
                        child: Text("Programing Language ", style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),
                      ),
                    ),
                    Align(
                      alignment: Alignment.topRight,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 20),
                        child: GestureDetector(
                          onTap: () {
                           Navigator.push(context, MaterialPageRoute(
                             builder: (context) => WelcomeProgramingScreen(),));
                          },
                        child: Text("More", style: TextStyle(fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),
                      ),
                    ),
                    ),
                      SizedBox(height: 20,),

                    horizontalProgramingSubjectRow(context),
                    SizedBox(height: 20,),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 15),
                        child: Text("Fun and Miscellaneous ", style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),
                      ),
                    ),
                    Align(
                      alignment: Alignment.topRight,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 20),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(
                              builder: (context) => WelcomeFunScreen(),));
                          },
                          child: Text("More", style: TextStyle(fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white)),
                        ),
                      ),
                    ),
                    SizedBox(height: 20,),
                    horizontalFunSubjectRow(context),
                    SizedBox(height: 20,),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 15),
                        child: Text("Planets and Galaxy ", style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),
                      ),
                    ),
                    Align(
                      alignment: Alignment.topRight,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 20),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(
                              builder: (context) => WelcomePlanetScreen(),));
                          },
                          child: Text("More", style: TextStyle(fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white)),
                        ),
                      ),
                    ),
                    SizedBox(height: 20,),
                    horizontalPlanetSubjectRow(context),
                    SizedBox(height: 20,),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 15),
                        child: Text("Inviroment and Naturals", style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),
                      ),
                    ),
                    Align(
                      alignment: Alignment.topRight,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 20),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(
                              builder: (context) => WelcomeInviromentScreen(),));
                          },
                          child: Text("More", style: TextStyle(fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white)),
                        ),
                      ),
                    ),
                    SizedBox(height: 20,),
                    horizontalInviromentSubjectRow(context),
                    SizedBox(height: 20,),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 15),
                        child: Text("Sports and Games", style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),
                      ),
                    ),
                    Align(
                      alignment: Alignment.topRight,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 20),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(
                              builder: (context) => WelcomeSportScreen(),));
                          },
                          child: Text("More", style: TextStyle(fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white)),
                        ),
                      ),
                    ),
                    SizedBox(height: 20,),
                    horizontalSportsSubjectRow(context),

                    SizedBox(height: 20,),



                    SizedBox(height: 20,),


                    SizedBox(height: 20,),

                    SizedBox(height: 20,),


                  ],


                ),

              ),


            ),

            Positioned(
                bottom: 50,
                right: 30,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(

                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: FloatingActionButton(
                    backgroundColor: Colors.amberAccent,
                    elevation: 10.0,
                    mini: false,
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(
                        builder: (context) => Newcarddesign()));
                    },
                    tooltip: 'ADD',
                    child: Icon(Icons.add),
                  ),
                ))
          ]
      ),
    );
  }



  // Make sure this imports the screen showing the quiz

  // Assuming you have a question data file

  Widget navigateToQuiz(BuildContext context, String subject) {
    // Example: subject data map (you can make this dynamic)
    final subjectDetails = {
      'Math': {
        'name': 'Mathematics',
        'color': Colors.orange,
        'questions': mathQuestions,
      },
      'Science': {
        'name': 'Science',
        'color': Colors.green,
        'questions': scienceQuestions,
      },
      // Add more subjects as needed
    };

    final details = subjectDetails[subject]!;

    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                QuizScreen(
                  subject: subject,
                  subjectName: details['name'],
                  subjectColor: details['color'],
                  questions: details['questions'],
                ),
          ),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blueAccent,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      child: const Text(
        'GO',
        style: TextStyle(
            fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
      ),
    );
  }}



Widget _buildSubjectCard(
    BuildContext context,
    String subjectName,
    String imagePath, // <-- use image path instead of icon
    //IconData icon,
    Color color,
    List<Map<String, dynamic>> questions,
    ) {
  return InkWell(
    onTap: () {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => QuizScreen(
            subjectName: subjectName,
            subjectColor: color,
            questions: questions, subject: subjectName,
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
            // Icon(
            //   icon,
            //   size: 60,
            //   color: Colors.white,
            //  ),
            Image.asset(
              imagePath,
              height: 140,
              width: 140,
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

