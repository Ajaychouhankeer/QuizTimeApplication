import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String fullName = '';
  String email = '';

  // Load user details from SharedPreferences
  Future<void> loadUserDetails() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      fullName = prefs.getString('full_name') ?? 'No name available';
      email = prefs.getString('email') ?? 'No email available';
    });
  }

  @override
  void initState() {
    super.initState();
    loadUserDetails();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      // body: Container(
      //   decoration: BoxDecoration(
      //       image: DecorationImage(image: AssetImage("assets/Images/bgImage.jpeg"),fit: BoxFit.cover)
      //
      //   ),        child: Padding(
      //     padding: const EdgeInsets.all(20.0),
      //     child: Column(
      //       crossAxisAlignment: CrossAxisAlignment.start,
      //       children: [
      //         // Profile Picture Section
      //         Center(
      //           child: CircleAvatar(
      //             radius: 60,
      //             backgroundColor: Colors.blueAccent,
      //             child: Icon(
      //               Icons.person,
      //               size: 80,
      //               color: Colors.white,
      //             ),
      //           ),
      //         ),
      //         SizedBox(height: 20),
      //
      //         // Full Name
      //         Text(
      //           'Full Name:',
      //           style: TextStyle(
      //             fontSize: 18,
      //             fontWeight: FontWeight.bold,
      //             color: Colors.black54,
      //           ),
      //         ),
      //         SizedBox(height: 5),
      //         Text(
      //           fullName,
      //           style: TextStyle(fontSize: 20, color: Colors.black),
      //         ),
      //         SizedBox(height: 20),
      //
      //         // Email
      //         Text(
      //           'Email:',
      //           style: TextStyle(
      //             fontSize: 18,
      //             fontWeight: FontWeight.bold,
      //             color: Colors.black54,
      //           ),
      //         ),
      //         SizedBox(height: 5),
      //         Text(
      //           email,
      //           style: TextStyle(fontSize: 20, color: Colors.black),
      //         ),
      //         SizedBox(height: 20),
      //
      //         // Logout Button
      //         Center(
      //           child: ElevatedButton(
      //             onPressed: () {
      //               // Logout functionality
      //               _logout(context);
      //             },
      //             style: ElevatedButton.styleFrom(
      //               backgroundColor: Colors.red, // Button color
      //               padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
      //               shape: RoundedRectangleBorder(
      //                 borderRadius: BorderRadius.circular(10),
      //               ),
      //             ),
      //             child: Text(
      //               'Logout',
      //               style: TextStyle(fontSize: 18),
      //             ),
      //           ),
      //         ),
      //       ],
      //     ),
      //   ),
      // ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/Images/bgImage.jpeg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Profile Picture Section
                  Center(
                    child: CircleAvatar(
                      radius: 60,
                      backgroundColor: Colors.blueAccent,
                      child: Icon(
                        Icons.person,
                        size: 80,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(height: 30),

                  // Full Name
                  Text(
                    'Full Name:',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black54,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    fullName,
                    style: TextStyle(fontSize: 20, color: Colors.black),
                  ),
                  SizedBox(height: 20),

                  // Email
                  Text(
                    'Email:',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black54,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    email,
                    style: TextStyle(fontSize: 20, color: Colors.black),
                  ),
                  SizedBox(height: 30),

                  // Logout Button
                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        _logout(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Logout',
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),

    );
  }

  // Logout function
  Future<void> _logout(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
          (Route<dynamic> route) => false,
    );
  }
}












































//class ProfileScreen extends StatelessWidget {
//   // Sample user data - replace with your actual data
//   final String fullName = "Ajay chouhan";
//   final String username = "@ajaychouhan";
//   final int followers = 20733;
//   final int following = 567;
//   final bool isFollowing = false;
//   final int attendedQuestions = 256;
//   final int rank = 15;
//   final int totalCoins = 1500;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.blue[900],
//       appBar: AppBar(
//         backgroundColor: Colors.blue[800],
//         title: Text(
//           'Profile',
//           style: TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         centerTitle: true,
//         elevation: 0,
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             // Profile Image, Name and Username
//             Container(
//               padding: EdgeInsets.symmetric(vertical: 20),
//               child: Column(
//                 children: [
//                   CircleAvatar(
//                     radius: 50,
//                     backgroundColor: Colors.white24,
//                     backgroundImage: AssetImage('assets/profile_image.jpg'),
//                     // Use NetworkImage for remote images
//                     // backgroundImage: NetworkImage('https://your-image-url.com'),
//                   ),
//                   SizedBox(height: 15),
//                   Text(
//                     fullName,
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 22,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   SizedBox(height: 5),
//                   Text(
//                     username,
//                     style: TextStyle(
//                       color: Colors.white70,
//                       fontSize: 16,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//
//             // Follow and Share Buttons
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Expanded(
//                     child: ElevatedButton(
//                       onPressed: () {
//                         // Follow/Unfollow logic
//                       },
//                       child: Text(
//                         isFollowing ? 'Following' : 'Follow',
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       style: ElevatedButton.styleFrom(
//                         foregroundColor: Colors.white, backgroundColor: isFollowing ? Colors.grey : Colors.blue[400],
//                         padding: EdgeInsets.symmetric(vertical: 12),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(25),
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(width: 15),
//                   Container(
//                     decoration: BoxDecoration(
//                       color: Colors.blue[700],
//                       shape: BoxShape.circle,
//                     ),
//                     child: IconButton(
//                       icon: Icon(Icons.share, color: Colors.white),
//                       onPressed: () {
//                         // Share profile logic
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//
//             // Followers and Following Count
//             Padding(
//               padding: EdgeInsets.symmetric(vertical: 15),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Column(
//                     children: [
//                       Text(
//                         followers.toString(),
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       Text(
//                         'Followers',
//                         style: TextStyle(
//                           color: Colors.white70,
//                           fontSize: 16,
//                         ),
//                       ),
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       Text(
//                         following.toString(),
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       Text(
//                         'Following',
//                         style: TextStyle(
//                           color: Colors.white70,
//                           fontSize: 16,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//
//             // Horizontal Line
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: 30),
//               child: Divider(color: Colors.white30, thickness: 1),
//             ),
//
//             // Stats Row (Attended Questions, Rank, Total Coins)
//             Padding(
//               padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   _buildStatItem(Icons.question_answer, 'Attended Questions', attendedQuestions.toString()),
//                   _buildStatItem(Icons.leaderboard, 'Rank', '#$rank'),
//                   _buildStatItem(Icons.monetization_on, 'Total Coins', totalCoins.toString()),
//                 ],
//               ),
//             ),
//
//             SizedBox(height: 10),
//
//             // Profile Options (Edit Profile, Privacy, etc.)
//             Container(
//               margin: EdgeInsets.all(15),
//               decoration: BoxDecoration(
//                 color: Colors.blue[800],
//                 borderRadius: BorderRadius.circular(15),
//               ),
//               child: Column(
//                 children: [
//                   _buildOptionTile(Icons.edit, 'Edit Profile', Icons.arrow_forward_ios,
//                       onTap: () {
//                         // Navigate to edit profile screen
//                       }
//                   ),
//                   _buildDivider(),
//                   _buildOptionTile(Icons.lock, 'Privacy', Icons.arrow_forward_ios,
//                       onTap: () {
//                         // Navigate to privacy settings
//                       }
//                   ),
//                   _buildDivider(),
//                   _buildOptionTile(Icons.card_giftcard, 'Rewards', Icons.arrow_forward_ios,
//                       onTap: () {
//                         // Navigate to rewards screen
//                       }
//                   ),
//                   _buildDivider(),
//                   _buildOptionTile(Icons.history, 'Activity', Icons.arrow_forward_ios,
//                       onTap: () {
//                         // Navigate to activity screen
//                       }
//                   ),
//                   _buildDivider(),
//                   _buildOptionTile(Icons.person, 'Personal Details', Icons.arrow_forward_ios,
//                       onTap: () {
//                         // Navigate to personal details screen
//                       }
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildStatItem(IconData icon, String label, String value) {
//     return Column(
//       children: [
//         Icon(icon, color: Colors.white70, size: 22),
//         SizedBox(height: 8),
//         Text(
//           value,
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         SizedBox(height: 3),
//         Text(
//           label,
//           style: TextStyle(
//             color: Colors.white70,
//             fontSize: 14,
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildOptionTile(IconData prefixIcon, String title, IconData suffixIcon, {VoidCallback? onTap}) {
//     return ListTile(
//       leading: Icon(prefixIcon, color: Colors.white),
//       title: Text(
//         title,
//         style: TextStyle(
//           color: Colors.white,
//           fontSize: 16,
//         ),
//       ),
//       trailing: Icon(suffixIcon, color: Colors.white70, size: 18),
//       onTap: onTap,
//     );
//   }
//
//   Widget _buildDivider() {
//     return Padding(
//       padding: EdgeInsets.only(left: 70),
//       child: Divider(color: Colors.white24, height: 1),
//     );
//   }
