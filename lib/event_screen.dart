import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class EventScreen extends StatelessWidget{
  @override
  Widget build(BuildContext  ) {

    return Scaffold(

      body:Container(
          decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage("assets/Images/bgImage.jpeg"),fit: BoxFit.cover)

          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
             children: [
               SizedBox(height: 50,),
               Container(
                 margin: const EdgeInsets.symmetric(horizontal: 20),
                 padding: const EdgeInsets.symmetric(vertical: 15),
                 decoration: BoxDecoration(
                   color: Colors.white,
                   borderRadius: BorderRadius.circular(15),
                 ),
                 child: const Center(
                   child: Text(
                     'Upcoming Events',
                     style: TextStyle(
                       fontSize: 24,
                       fontWeight: FontWeight.bold,
                       color: Colors.black,
                     ),
                   ),
                 ),
               ),
               Padding(
                 padding: const EdgeInsets.all(15.0),
                 child: Card(
                   child: Container(
                     height: 200,
                     width: 600,
                     color: Colors.pinkAccent,
                     child: Row(
                       children: [
                         Padding(
                           //padding: const EdgeInsets.all(10.0),
                           padding: const EdgeInsets.only(top: 40.0,left: 25.0),
                           child: Column(
                             children: [
                               Text("Let's",style: TextStyle(fontSize: 25,color: Colors.white)),
                               Text("Play",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white)),
                               Text("Together",style: TextStyle(fontSize: 25,color: Colors.white)),
                             ],
                           ),
                         ),
                         SizedBox(width: 110,),
                         Image.asset("assets/Images/trophy.png",width: 150,),
                       ],
                     ),
                   ),
                 ),

               ),
               Padding(
                 padding: const EdgeInsets.all(15.0),
                 child: Card(
                   child: Container(
                     height: 200,
                     width: 600,
                     color: Colors.teal,
                     child: Row(
                       children: [
                         Padding(
                           //padding: const EdgeInsets.all(10.0),
                           padding: const EdgeInsets.only(top: 40.0,left: 25.0),
                           child: Column(
                             children: [
                               Text("Quiz",style: TextStyle(fontSize: 25,color: Colors.white,fontWeight:FontWeight.bold)),
                               Text("Tournament",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white)),
                               Text("Join And Win",style: TextStyle(fontSize: 25,color: Colors.white)),
                             ],
                           ),
                         ),
                         SizedBox(width: 60,),
                         Image.asset("assets/Images/award.png",width: 150,),
                       ],
                     ),
                   ),
                 ),

               ),
               Padding(
                 padding: const EdgeInsets.all(15.0),
                 child: Card(
                   child: Container(
                     height: 200,
                     width: 600,
                     color: Colors.amber,
                     child: Row(
                       children: [
                         Padding(
                           //padding: const EdgeInsets.all(10.0),
                           padding: const EdgeInsets.only(top: 40.0,left: 25.0),
                           child: Column(
                             children: [
                               Text("Win Certificate",style: TextStyle(fontSize: 25,color: Colors.white)),
                               Text("Just Play ",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white)),
                               Text("And Earn...",style: TextStyle(fontSize: 25,color: Colors.white)),
                             ],
                           ),
                         ),
                         SizedBox(width: 40,),
                         Image.asset("assets/Images/certificate.png",width: 150,),
                       ],
                     ),
                   ),
                 ),

               ),
               Padding(
                 padding: const EdgeInsets.all(15.0),
                 child: Card(
                   child: Container(
                     height: 200,
                     width: 600,
                     color: Colors.teal,
                     child: Row(
                       children: [
                         Padding(
                           //padding: const EdgeInsets.all(10.0),
                           padding: const EdgeInsets.only(top: 40.0,left: 25.0),
                           child: Column(
                             children: [
                               Text("Quiz",style: TextStyle(fontSize: 25,color: Colors.white,fontWeight:FontWeight.bold)),
                               Text("Tournament",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white)),
                               Text("Join And Win",style: TextStyle(fontSize: 25,color: Colors.white)),
                             ],
                           ),
                         ),
                         SizedBox(width: 60,),
                         Image.asset("assets/Images/award.png",width: 150,),
                       ],
                     ),
                   ),
                 ),

               ),
               Padding(
                 padding: const EdgeInsets.all(15.0),
                 child: Card(
                   child: Container(
                     height: 200,
                     width: 600,
                     color: Colors.pinkAccent,
                     child: Row(
                       children: [
                         Padding(
                           //padding: const EdgeInsets.all(10.0),
                           padding: const EdgeInsets.only(top: 40.0,left: 25.0),
                           child: Column(
                             children: [
                               Text("Let's",style: TextStyle(fontSize: 25,color: Colors.white)),
                               Text("Play",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white)),
                               Text("Together",style: TextStyle(fontSize: 25,color: Colors.white)),
                             ],
                           ),
                         ),
                         SizedBox(width: 110,),
                         Image.asset("assets/Images/trophy.png",width: 150,),
                       ],
                     ),
                   ),
                 ),

               ),
               Padding(
                 padding: const EdgeInsets.all(15.0),
                 child: Card(
                   child: Container(
                     height: 200,
                     width: 600,
                     color: Colors.teal,
                     child: Row(
                       children: [
                         Padding(
                           //padding: const EdgeInsets.all(10.0),
                           padding: const EdgeInsets.only(top: 40.0,left: 25.0),
                           child: Column(
                             children: [
                               Text("Quiz",style: TextStyle(fontSize: 25,color: Colors.white,fontWeight:FontWeight.bold)),
                               Text("Tournament",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white)),
                               Text("Join And Win",style: TextStyle(fontSize: 25,color: Colors.white)),
                             ],
                           ),
                         ),
                         SizedBox(width: 60,),
                         Image.asset("assets/Images/award.png",width: 150,),
                       ],
                     ),
                   ),
                 ),

               ),

               Row(
                 children: [

                 ],
               )



             ],
                ),
          )





      ));

  }

}