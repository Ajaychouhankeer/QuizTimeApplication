 import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quiztime_application/event_screen.dart';
import 'package:quiztime_application/friends_screen.dart';
import 'package:quiztime_application/home_screen.dart';
import 'package:quiztime_application/login_screen.dart';
import 'package:quiztime_application/profile_screen.dart';
import 'package:quiztime_application/register_screen.dart';

import 'ExamSection/teacher_category_screen.dart';
import 'Quizsection/welcome_programing_screen.dart';
import 'Quizsection/welcome_screen.dart';
import 'about_screen.dart';
import 'buttomnavigation_bar.dart';

  import 'package:shared_preferences/shared_preferences.dart';
 import 'login_screen.dart'; // Apne login screen ka exact file path lagaye


class MainScreen extends StatefulWidget{
  @override
  State<MainScreen> createState() => _MainScreenState();
}
//lop out code
 Future<void> _logout(BuildContext context) async {
   SharedPreferences prefs = await SharedPreferences.getInstance();
   await prefs.clear();

   Navigator.pushAndRemoveUntil(
     context,
     MaterialPageRoute(builder: (context) => LoginScreen()),
         (Route<dynamic> route) => false,
   );
 }


 //lopout code

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;




   final List<Widget> _screens = [
    HomeScreen(),
     EventScreen(),
     FriendsScreen(),
     ProfileScreen(),
     WelcomeProgramingScreen(),
     WelcomeScreen(),
     TeacherCategoryScreen()
   ];


     //ExamRoomApp()

    //RegisterScreen(),
    //AboutScreen(),
    //EventScreen(),
    //FriendsScreen(),
    // ProfileScreen(),



  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
   return Scaffold(
       //appBar: AppBar(
         appBar: AppBar(
           backgroundColor: Colors.orange.shade300,
           title: Row(
             children: [
               Image.asset("assets/Images/Head.png",width: 80,),
               Image.asset("assets/Images/TIME.png",width: 80,),
             ],
           ),
         ),

         endDrawer: Drawer(

           child: ListView(
             padding: EdgeInsets.zero,
             children: [
               DrawerHeader(
                 decoration: BoxDecoration(
                   color: Colors.blue,
                 ),
                 child: Text(
                   'App Menu',
                   style: TextStyle(
                     color: Colors.white,
                     fontSize: 24,
                   ),
                 ),
               ),
               ListTile(
                 leading: Icon(Icons.home),
                 title: Text('Home'),
                 onTap: () {
                   // Navigate to home screen
                   Navigator.pop(context); // Close the drawer
                   // Add navigation logic here
                 },
               ),
               ListTile(
                 leading: Icon(Icons.account_circle),
                 title: Text('Profile'),
                 onTap: () {
                   // Navigate to profile screen

                   // Add navigation logic here
                 },
               ),
               ListTile(
                 leading: Icon(Icons.settings),
                 title: Text('Settings'),
                 onTap: () {
                   // Navigate to settings screen
                   Navigator.pop(context);
                   // Add navigation logic here
                 },
               ),
               ListTile(
                 leading: Icon(Icons.privacy_tip),
                 title: Text('Privecy'),
                 onTap: () {
                   // Navigate to settings screen
                   Navigator.pop(context);
                   // Add navigation logic here
                 },
               ),


               Divider(),
               ListTile(
                 leading: Icon(Icons.logout),
                 title: Text('Logout'),
                 onTap: () {
                   _logout(context);
                  // Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
                 },
               ),
             ],
           ),
         ),
     body: Container(
       decoration: BoxDecoration(
           image: DecorationImage(image: AssetImage("assets/Images/bgImage.jpeg"),fit: BoxFit.cover)

       ),
       child: IndexedStack(
         index: _selectedIndex,
         children: _screens,
       ),
     ),

     bottomNavigationBar: BottomNavigationBar(
       backgroundColor: Colors.red,
       currentIndex: _selectedIndex,
       onTap: _onItemTapped,
       selectedItemColor: Colors.blue,
       unselectedItemColor: Colors.grey,
       items: [
         BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
         BottomNavigationBarItem(icon: Icon(Icons.emoji_events), label: 'Events'),
         BottomNavigationBarItem(
             icon: Icon(Icons.supervisor_account_sharp), label: 'Exam Room'),
         BottomNavigationBarItem(
             icon: Icon(Icons.account_circle), label: 'Profile'),
       ],
     ),







   );
}


}