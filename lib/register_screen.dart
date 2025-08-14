import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quiztime_application/home_screen.dart';
import 'package:quiztime_application/main_Screen.dart';

import 'package:quiztime_application/profile_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';


import 'login_screen.dart';


import 'package:flutter/material.dart';
import 'login_screen.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_screen.dart'; // Import login screen
import 'profile_screen.dart'; // Import profile screen
import 'main_screen.dart'; // Import main screen

class RegisterScreen extends StatefulWidget {
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;
  bool _obscureRePassword = true;

  // Controllers for text fields
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _rePasswordController = TextEditingController();

  @override
  void dispose() {
    _fullNameController.dispose();
    _usernameController.dispose();
    _contactController.dispose();
    _passwordController.dispose();
    _rePasswordController.dispose();
    super.dispose();
  }

  // Register function jisme user ki information SharedPreferences me save karenge
  Future<void> _register() async {
    if (_formKey.currentState?.validate() ?? false) {
      // SharedPreferences instance lena
      SharedPreferences prefs = await SharedPreferences.getInstance();

      // User information ko SharedPreferences me save karna
      await prefs.setString('full_name', _fullNameController.text);
      await prefs.setString('username', _usernameController.text);
      await prefs.setString('contact', _contactController.text);
      await prefs.setString('password', _passwordController.text);

      // Profile Screen pe navigate karna
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => ProfileScreen()), // ProfileScreen pe jaayenge
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage("assets/Images/bgImage.jpeg"), fit: BoxFit.cover),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("assets/Images/mainpic.png", width: 200),
                SizedBox(width: 100),
                GestureDetector(
                  onTap: () {
                   // Navigator.push(context, MaterialPageRoute(builder: (context) => MainScreen()));
                  },
                  child: Container(
                    width: 100,
                    height: 100,
                    child: Image.asset("assets/Images/QuizAppLogoNew.png"),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Title
                      const Text(
                        'Create Account',
                        style: TextStyle(
                          fontSize: 28, color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 30),

                      // Full Name Field
                      TextFormField(
                        controller: _fullNameController,
                        decoration: const InputDecoration(
                          labelText: 'Enter your full name',
                          labelStyle: TextStyle(color: Colors.white),
                          prefixIcon: Icon(Icons.person, color: Colors.white),
                          border: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.white)
                          ),
                          enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.white)
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.yellow)
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your full name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 15),

                      // Username Field
                      TextFormField(
                        controller: _usernameController,
                        decoration: const InputDecoration(
                          labelText: 'Enter user name',
                          labelStyle: TextStyle(color: Colors.white),
                          prefixIcon: Icon(Icons.account_circle, color: Colors.white),
                          border: OutlineInputBorder(),
                          enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.white)
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.yellow)
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter a username';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 15),

                      // Mobile/Gmail Field
                      TextFormField(
                        controller: _contactController,
                        decoration: const InputDecoration(
                          labelText: 'Enter Mobile/Gmail',
                          labelStyle: TextStyle(color: Colors.white),
                          prefixIcon: Icon(Icons.contact_mail, color: Colors.white),
                          border: OutlineInputBorder(),
                          enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.white)
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.yellow)
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 15),

                      // Password Field
                      TextFormField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        decoration: InputDecoration(
                          labelText: 'Create password',
                          labelStyle: TextStyle(color: Colors.white),
                          prefixIcon: const Icon(Icons.lock, color: Colors.white),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword ? Icons.visibility_off : Icons.visibility, color: Colors.white,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                          ),
                          border: const OutlineInputBorder(),
                          enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.white)
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.yellow)
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter a password';
                          } else if (value.length < 6) {
                            return 'Password must be at least 6 characters';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 15),

                      // Re-enter Password Field
                      TextFormField(
                        controller: _rePasswordController,
                        obscureText: _obscureRePassword,
                        decoration: InputDecoration(
                          labelText: 'Re password',
                          labelStyle: TextStyle(color: Colors.white),
                          prefixIcon: const Icon(Icons.lock_outline, color: Colors.white),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscureRePassword ? Icons.visibility_off : Icons.visibility, color: Colors.white,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscureRePassword = !_obscureRePassword;
                              });
                            },
                          ),
                          border: const OutlineInputBorder(),
                          enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.white)
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.yellow)
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please re-enter your password';
                          } else if (value != _passwordController.text) {
                            return 'Passwords do not match';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 25),

                      // Register Button
                      ElevatedButton(
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            try {
                              final email = _contactController.text.trim();
                              final password = _passwordController.text.trim();

                              UserCredential userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
                                email: email,
                                password: password,
                              );

                              // Registration success
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Registered Successfully!')),
                              );

                              // Save data to SharedPreferences
                              SharedPreferences prefs = await SharedPreferences.getInstance();
                              await prefs.setString('full_name', _fullNameController.text);
                              await prefs.setString('username', _usernameController.text);
                              await prefs.setString('contact', _contactController.text);
                              await prefs.setString('password', _passwordController.text);

                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(builder: (context) => LoginScreen()),
                              );
                            } on FirebaseAuthException catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Error: ${e.message}')),
                              );
                            }
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          'Register',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Login Redirect
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children:[
                          TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => LoginScreen()),
                            );
                          },
                          child: const Text(
                            'Already have an account?',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => LoginScreen()),
                              );
                            },
                            child: const Text(
                              'Login',
                              style: TextStyle(color: Colors.yellow),
                            ),
                          ),

                      ],
                     ),

                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

















// class RegisterScreen extends StatefulWidget
// {
//   @override
//   State<RegisterScreen> createState() => _RegisterScreenState();
// }
//     class _RegisterScreenState extends State<RegisterScreen> {
// final _formKey = GlobalKey<FormState>();
// bool _obscurePassword = true;
// bool _obscureRePassword = true;
//
//
// // // Controllers for text fields
//       final TextEditingController _fullNameController = TextEditingController();
//       final TextEditingController _usernameController = TextEditingController();
//       final TextEditingController _contactController = TextEditingController();
//       final TextEditingController _passwordController = TextEditingController();
//       final TextEditingController _rePasswordController = TextEditingController();
//
//
//       @override
//       void dispose() {
//       _fullNameController.dispose();
//       _usernameController.dispose();
//       _contactController.dispose();
//       _passwordController.dispose();
//       _rePasswordController.dispose();
//       super.dispose();
//       }
//
//
//
//
//
//       // Register function jisme user ki information SharedPreferences me save karenge
//       Future<void> _register() async {
//         if (_formKey.currentState?.validate() ?? false) {
//           // SharedPreferences instance lena
//           SharedPreferences prefs = await SharedPreferences.getInstance();
//
//           // User information ko SharedPreferences me save karna
//           await prefs.setString('full_name', fullNameController.text);
//           await prefs.setString('email', emailController.text);
//           await prefs.setString('password', passwordController.text);
//
//           // Profile Screen pe navigate karna
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(builder: (context) => ProfileScreen()), // ProfileScreen pe jaayenge
//           );
//         }
//       }
//
//
//
//
//
//
//
//
//
//
//
//
//
// //class _RegisterScreenState extends State<RegisterScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         resizeToAvoidBottomInset: false,
//
//
//       body: Container(
//         decoration: BoxDecoration(
//             image: DecorationImage(image: AssetImage("assets/Images/bgImage.jpeg"),fit: BoxFit.cover)
//
//         ),
//
//         //color: Color(0xFFa9d2fe),
//         child: Column(
//             mainAxisAlignment: MainAxisAlignment.start,
//
//             children: [
//               SizedBox(height: 30),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Image.asset("assets/Images/mainpic.png",width: 200,),
//
//                  // Image.asset("assets/Images/Improve  .png",width: 100,),
//                   SizedBox(width: 100),
//
//                   GestureDetector(
//                     onTap: (){
//                       Navigator.push(context, MaterialPageRoute(builder: (context) => MainScreen(),));
//                     },
//                     child: Container(
//
//                       width: 100,
//                       height: 100,
//                       //color: Colors.green,
//                       child: Image.asset("assets/Images/QuizAppLogoNew.png"),
//
//                     ),
//                   ),
//                 ],
//
//               ),
//               SizedBox(height: 10),
//
//       Center(
//       child: SingleChildScrollView(
//       padding: const EdgeInsets.all(20.0),
//       child: Form(
//       key: _formKey,
//       child: Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       crossAxisAlignment: CrossAxisAlignment.stretch,
//       children: [
//       // Title
//       const Text(
//       'Create Account',
//       style: TextStyle(
//       fontSize: 28,color:Colors.white,
//       fontWeight: FontWeight.bold,
//       ),
//       textAlign: TextAlign.center,
//       ),
//       const SizedBox(height: 30),
//
//       // Full Name Field
//       TextFormField(
//       controller: _fullNameController,
//       decoration: const InputDecoration(
//       labelText: 'Enter your full name',
//         labelStyle: TextStyle(color: Colors.white), //i added
//       prefixIcon: Icon(Icons.person,color: Colors.white,),
//       border: OutlineInputBorder(
//         borderSide: BorderSide(color: Colors.white) //i added
//       ),
//         enabledBorder: OutlineInputBorder(
//             borderSide: BorderSide(color: Colors.white) //i added
//         ),
//         focusedBorder: OutlineInputBorder(
//             borderSide: BorderSide(color: Colors.yellow) //i added
//         ),
//
//       ),
//       validator: (value) {
//       if (value == null || value.isEmpty) {
//       return 'Please enter your full name';
//       }
//       return null;
//       },
//       ),
//       const SizedBox(height: 15),
//
//
//
//       // Username Field
//       TextFormField(
//       controller: _usernameController,
//       decoration: const InputDecoration(
//       labelText: 'Enter user name',
//         labelStyle: TextStyle(color: Colors.white), //i added
//       prefixIcon: Icon(Icons.account_circle,color: Colors.white,),
//       border: OutlineInputBorder(),
//         enabledBorder: OutlineInputBorder(
//             borderSide: BorderSide(color: Colors.white) //i added
//         ),
//         focusedBorder: OutlineInputBorder(
//             borderSide: BorderSide(color: Colors.yellow) //i added
//         ),
//       ),
//       validator: (value) {
//       if (value == null || value.isEmpty) {
//       return 'Please enter a username';
//       }
//       return null;
//       },
//       ),
//       const SizedBox(height: 15),
//
//
//
//       // Mobile/Gmail Field
//       TextFormField(
//       controller: _contactController,
//       decoration: const InputDecoration(
//       labelText: 'Enter Mobile/Gmail',
//         labelStyle: TextStyle(color: Colors.white), //i added
//       prefixIcon: Icon(Icons.contact_mail,color: Colors.white,),
//       border: OutlineInputBorder(),
//         enabledBorder: OutlineInputBorder(
//             borderSide: BorderSide(color: Colors.white) //i added
//         ),
//         focusedBorder: OutlineInputBorder(
//             borderSide: BorderSide(color: Colors.yellow) //i added
//         ),
//       ),
//       validator: (value) {
//       if (value == null || value.isEmpty) {
//       return 'Please enter your email';
//       }
//       return null;
//       },
//       ),
//       const SizedBox(height: 15),
//
//
//
//       // Password Field
//       TextFormField(
//       controller: _passwordController,
//       obscureText: _obscurePassword,
//       decoration: InputDecoration(
//       labelText: 'Create password',
//         labelStyle: TextStyle(color: Colors.white), //i added
//       prefixIcon: const Icon(Icons.lock,color: Colors.white,),
//       suffixIcon: IconButton(
//       icon: Icon(
//       _obscurePassword ? Icons.visibility_off : Icons.visibility,color: Colors.white,
//       ),
//       onPressed: () {
//       setState(() {
//       _obscurePassword = !_obscurePassword;
//       });
//       },
//       ),
//       border: const OutlineInputBorder(),
//         enabledBorder: OutlineInputBorder(
//             borderSide: BorderSide(color: Colors.white) //i added
//         ),
//         focusedBorder: OutlineInputBorder(
//             borderSide: BorderSide(color: Colors.yellow) //i added
//         ),
//       ),
//       validator: (value) {
//       if (value == null || value.isEmpty) {
//       return 'Please enter a password';
//       } else if (value.length < 6) {
//       return 'Password must be at least 6 characters';
//       }
//       return null;
//       },
//       ),
//       const SizedBox(height: 15),
//
//
//       // Re-enter Password Field
//       TextFormField(
//       controller: _rePasswordController,
//       obscureText: _obscureRePassword,
//       decoration: InputDecoration(
//       labelText: 'Re password',
//         labelStyle: TextStyle(color: Colors.white), //i added
//       prefixIcon: const Icon(Icons.lock_outline,color: Colors.white,),
//       suffixIcon: IconButton(
//       icon: Icon(
//       _obscureRePassword ? Icons.visibility_off : Icons.visibility,color: Colors.white,
//       ),
//       onPressed: () {
//       setState(() {
//       _obscureRePassword = !_obscureRePassword;
//       });
//       },
//       ),
//       border: const OutlineInputBorder(),
//         enabledBorder: OutlineInputBorder(
//             borderSide: BorderSide(color: Colors.white) //i added
//         ),
//         focusedBorder: OutlineInputBorder(
//             borderSide: BorderSide(color: Colors.yellow) //i added
//         ),
//       ),
//       validator: (value) {
//       if (value == null || value.isEmpty) {
//       return 'Please re-enter your password';
//       } else if (value != _passwordController.text) {
//       return 'Passwords do not match';
//       }
//       return null;
//       },
//       ),
//       const SizedBox(height: 25),
//
//       // Register Button
//       ElevatedButton(
//       onPressed: () async {
//         {
//           try {
//             // Register with Firebase
//             UserCredential userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
//               email: _emailController.text.trim(),
//               password: _passwordController.text.trim(),
//             );
//
//             // Registration success
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(content: Text('Registered Successfully!')),
//             );
//
//             // Navigate to LoginScreen
//             Navigator.pushReplacement(
//               context,
//               MaterialPageRoute(builder: (context) => LoginScreen()),
//             );
//           } catch (e) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(content: Text('Registration failed: ${e.toString()}')),
//             );
//           }
//
//
//           if (_formKey.currentState!.validate()) {
//             try {
//               // Check if contact input is email
//               final email = _contactController.text.trim();
//               final password = _passwordController.text.trim();
//
//               final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
//                 email: email,
//                 password: password,
//               );
//
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(content: Text('Registration Successful')),
//               );
//
//               // Navigate to login screen
//               Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(builder: (context) => LoginScreen()),
//               );
//             } on FirebaseAuthException catch (e) {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text('Error: ${e.message}')),
//               );
//             }
//           }
//         };
//
//         //gpt code
//       if (_formKey.currentState!.validate()) {
//       // Registration logic would go here
//       ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text('Processing Registration')),
//       );
//       }
//       },
//
//       style: ElevatedButton.styleFrom(
//       padding: const EdgeInsets.symmetric(vertical: 15),
//       shape: RoundedRectangleBorder(
//       borderRadius: BorderRadius.circular(8),
//       ),
//       ),
//       child: const Text(
//       'Register',
//       style: TextStyle(fontSize: 16),
//       ),
//       ),
//
//
//       const SizedBox(height: 20),
//
//       // Already have an account? Login
//       Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//       const Text('Already have an Account? ',style: TextStyle(color: Colors.white),),
//       TextButton(
//       onPressed: () {
//       // Navigate to login screen logic
//         Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
//       },
//       child: const Text('Login',style: TextStyle(color: Colors.yellow),),
//       ),
//       ],
//       ),
//       ],
//       ),
//       ),
//       ),
//       ),
//
//
//             ]
//         ),
//       ));
//
//   }
// }



