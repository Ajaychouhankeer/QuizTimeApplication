import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quiztime_application/home_screen.dart';
import 'package:quiztime_application/login_screen.dart';
import 'package:quiztime_application/register_screen.dart';

import 'about_screen.dart';

class FirstpageScreen extends StatefulWidget{
  @override
  State<FirstpageScreen> createState() => _FirstpageScreenState();
}

class _FirstpageScreenState extends State<FirstpageScreen> {
  int _selectedIndex = 0;
  final List<Widget> _screens = [
    HomeScreen(),
    LoginScreen(),
    RegisterScreen(),
    AboutScreen()


  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              Image.asset("assets/Images/Head.png"),
              Image.asset("assets/Images/TIME.png"),
            ],
          ),
        ),



        //centerTitle: true,

        body: Container(
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage("assets/Images/Bg_image.jpeg"),fit: BoxFit.cover)

            ),
         // color: Color(0xFFa9d2fe),
          child: Column(
              mainAxisAlignment: MainAxisAlignment.start,

              children: [
                SizedBox(height: 100),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    Image.asset("assets/Images/Improve  .png",width: 200,),
                    SizedBox(width: 80),
                  ],
                ),
                // SizedBox(height: 10,),



                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [

                    //SizedBox(height: 50),
                    SizedBox(width: 10),
                    Image.asset("assets/Images/Your Mind.png",width: 300,),
                    // SizedBox(width: 10),
                  ],
                ),
                SizedBox(height: 20,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 250,
                      height: 50,

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),

                      ),
                      child: Container(
                          alignment: Alignment.center,
                          //   width: 500,
                          //   height: 40,
                          margin: EdgeInsets.all(11.8),

                          child: Image.asset("assets/Images/Join The Fun.png")),
                    ),
                    SizedBox(width: 50),


                  ],
                ),
                SizedBox(height: 100),
                Container(
                  width: 200,
                  height: 200,
                  //color: Colors.green,
                  child: Image.asset("assets/Images/QuizAppLogoNew.png"),
                ),
                SizedBox(height: 100),

                GestureDetector(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => RegisterScreen(),));
                  },
                  child: Card(


                    elevation: 15,

                    child: Container(
                      width: 400,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(10),

                      ),
                      child: Center(child: Text("Get Started",style: TextStyle(fontSize: 30,color: Colors.white, fontWeight: FontWeight.bold),)),
                    ),
                  ),
                ),


                //SizedBox(height: 90,),

              ]
          ),
        ));
  }
}