import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class NewSubjectSelectionScreen extends StatelessWidget {
  const NewSubjectSelectionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFADE1EA), // Light blue background
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  // Header
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 12.0),
                    margin: const EdgeInsets.only(bottom: 16.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: const Center(
                      child: Text(
                        'Select Your Subject',
                        style: TextStyle(
                          fontSize: 18.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  // Subject Cards
                  const SubjectCard(
                    title: 'Science',
                    description: 'Just Click on this button and play Quiz time',
                    iconPath: 'assets/Images/science.png',

                  ),
                  const SizedBox(height: 16),

                  const SubjectCard(
                    title: 'Space',
                    description: 'Just Click on this button and play Quiz time',
                    iconPath: 'assets/Images/ufo.png',
                  ),
                  const SizedBox(height: 16),

                  const SubjectCard(
                    title: 'Technology',
                    description: 'Just Click on this button and play Quiz time',
                    iconPath: 'assets/Images/creative.png',
                  ),
                  const SizedBox(height: 16),

                  const SubjectCard(
                    title: 'Earth',
                    description: 'Just Click on this button and play Quiz time',
                    iconPath: 'assets/Images/book.png',
                  ),
                  const SizedBox(height: 16),

                  const SubjectCard(
                    title: 'Computer',
                    description: 'Just Click on this button and play Quiz time',
                    iconPath: 'assets/Images/book.png',
                  ),
                  const SizedBox(height: 16),

                  const SubjectCard(
                    title: 'Electronic',
                    description: 'Just Click on this button and play Quiz time',
                    iconPath: 'assets/Images/book.png',
                  ),
                  const SizedBox(height: 16),

                  const SubjectCard(
                    title: 'Gegets',
                    description: 'Just Click on this button and play Quiz time',
                    iconPath: 'assets/Images/book.png',
                  ),
                ],
              ),
            ),
          ),
      ),

    );
  }
}


class SubjectCard extends StatelessWidget {
  final String title;
  final String description;
  final String iconPath;

  const SubjectCard({
    Key? key,
    required this.title,
    required this.description,
    required this.iconPath,
  }) : super(key: key);




  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top row with icon and title
          Row(
            children: [
              // Left icon
              Image.asset(
                iconPath,
                width: 32,
                height: 32,
              ),
              const SizedBox(width: 12),
              // Title
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12.0),

          // Description
          Text(
            description,
            style: const TextStyle(
              fontSize: 14.0,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 12.0),

          // Button

          InkWell(
            onTap: () {

            },
            child: Container(
              width: double.infinity,
              height: 42,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF45C8DC), Color(0xFF45DCC8)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(24.0),
                border: Border.all(color: Colors.white, width: 1),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Left side text
                  const Padding(
                    padding: EdgeInsets.only(left: 24.0),
                    child: Text(
                      'GO',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16.0,
                      ),
                    ),
                  ),

                  // Right side icon
                  const Padding(
                    padding: EdgeInsets.only(right: 16.0),
                    child: Icon(
                      Icons.double_arrow,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          )



        ],
      ),
    );
  }
}