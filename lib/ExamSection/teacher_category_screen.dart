import 'package:flutter/material.dart';
import 'objective_test_form_screen.dart';


class TeacherCategoryScreen extends StatelessWidget {
  @override


  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Select Test Category')),
      body: Container(
        decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage("assets/Images/bgImage.jpeg"),fit: BoxFit.cover)

        ),


        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Choose Test Type', style: TextStyle(fontSize: 20,color: Colors.white,fontWeight: FontWeight.bold)),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(

                  backgroundColor: Colors.orange

                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ObjectiveTestFormScreen()),
                  );
                },
                child: Text('Objective Questions',style: TextStyle(color: Colors.white),),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green

                ),
                onPressed: () {
                  // Future: Add Big Question form screen
                },
                child: Text('Big Questions (Coming Soon)'),
              ),
            ],
          ),
        ),
      ),



    );



  }
}
