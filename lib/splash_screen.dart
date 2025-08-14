import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'FirstPage_Screen.dart';
import 'main_Screen.dart';

class SplashScreen extends StatefulWidget

{
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {



  @override

  void initState(){
    super.initState();
    Timer(Duration(seconds: 3),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => FirstpageScreen(),));


    });


  }
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage("assets/Images/Bg_image.jpeg"),fit: BoxFit.cover)

        ),
        //color: Color(0xFFa9d2fe),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                child:
                  Image.asset("assets/Images/QuizAppLogoNew.png",width: 200,),

              ),
              Text("Quiz Time",style: TextStyle(fontSize: 40,fontWeight: FontWeight.bold,color: Colors.white),),
            ],
          ),
        ),
      )
    );

  }
}