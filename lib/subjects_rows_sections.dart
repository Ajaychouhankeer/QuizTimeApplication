import 'package:flutter/material.dart';

import 'Quizsection/quiz_screen.dart';
import 'Quizsection/result_screen.dart';

Widget horizontalSubjectRow(BuildContext context) {
  return SizedBox(
    height: 160, // Equal height for square shape
    child: ListView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'science',
            'Science',
            'assets/Images/science.png',
            Colors.green,
            scienceQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'physics',
            'Physics',
            'assets/Images/electronic-circuit.png',
            Colors.blue,
            physicsQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'technology',
            'Technology',
            'assets/Images/creative.png',
            Colors.deepPurple,
            technologyQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'computer',
            'Computer',
            'assets/Images/desktop-computer.png',
            Colors.blue,
            computerQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'history',
            'History',
            'assets/Images/science.png',
            Colors.orange,
            historyQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'gk',
            'Gk',
            'assets/Images/book.png',
            Colors.amberAccent,
            gkQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'animal',
            'Animal',
            'assets/Images/animals.png',
            Colors.pink,
            animalQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'space',
            'Space',
            'assets/Images/ufo.png',
            Colors.red,
            spaceQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'methematics',
            'Mathematics',
            'assets/Images/science.png',
            Colors.yellow,
            mathsQuestions,
          ),
        ),

        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'sports',
            'Sports',
            'assets/Images/cricket.png',
            Colors.purple,
            sportsQuestions,
          ),

        ),
        // Add more cards in same way...
      ],
    ),
  );
}

Widget horizontalProgramingSubjectRow(BuildContext context) {
  return SizedBox(
    height: 160, // Equal height for square shape
    child: ListView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'java',
            'Java',
            'assets/Images/Java.png',
            Colors.red,
            javaQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'python',
            'Python',
            'assets/Images/Python.png',
            Colors.blueAccent,
            pythonQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'html',
            'Html',
            'assets/Images/Html.png',
            Colors.deepPurple,
            htmlQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'css',
            'Css',
            'assets/Images/CssLogo.png',
            Colors.yellow,
            cssQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'react',
            'React',
            'assets/Images/React.png',
            Colors.greenAccent,
            reactQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'javascript',
            'Javascript',
            'assets/Images/JavaScript.png',
            Colors.amberAccent,
            javascriptQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'c++',
            'C++',
            'assets/Images/CPlus.png',
            Colors.pink,
            cppQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'c',
            'C',
            'assets/Images/C.png',
            Colors.brown,
            cQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'ruby on Rails',
            'Ruby on Rails',
            'assets/Images/Ruby.png',
            Colors.yellow,
            rubyOnRailsQuestions,
          ),
        ),

        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'mysql Db',
            'Mysql Db',
            'assets/Images/mysql.png',
            Colors.purple,
            mysqlDbQuestions,
          ),

        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'swift',
            'Swift',
            'assets/Images/Swift.png',
            Colors.orangeAccent,
            swiftQuestions,
          ),

        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'dart',
            'Dart',
            'assets/Images/science.png',
            Colors.redAccent,
            dartQuestions,
          ),

        ),
        // Add more cards in same way...
      ],
    ),
  );
}

Widget VerticleProgramingSubjects(BuildContext context){
  return Container(
    child: SafeArea(
    child: Column(
    children: [
    const SizedBox(height: 40),
    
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
    Colors.deepPurpleAccent,
    javaQuestions,
    ),
    
    _buildSubjectCard(
    context,
    'python',
    'Python',
    'assets/Images/Python.png',
    Colors.yellowAccent,
    pythonQuestions,
    ),
    _buildSubjectCard(
    context,
    'html',
    'Html',
    'assets/Images/Html.png',
    Colors.blueGrey,
    htmlQuestions,
    ),
    _buildSubjectCard(
    context,
    'css',
    'Css',
    'assets/Images/CssLogo.png',
    Colors.deepPurple,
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
    Colors.blue,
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
    Colors.red,
    swiftQuestions,
    ),
    
    _buildSubjectCard(
    context,
    'dart',
    'Dart',
    'assets/Images/science.png',
    Colors.purple,
    dartQuestions,
    ),
    
    ],
    ),
    ),
    ),
    ],
    ),
    ),
  );

}

Widget horizontalFunSubjectRow(BuildContext context) {
  return SizedBox(
    height: 160, // Equal height for square shape
    child: ListView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [

        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'movies',
            'Movies',
            'assets/Images/movies.png',
            Colors.greenAccent,
            movieQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'bollywood',
            'Boolywood',
            'assets/Images/bollywood.png',
            Colors.yellow,
            bollywoodQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'tvShow',
            'TvShow',
            'assets/Images/tv-show.png',
            Colors.deepPurple,
            tvShowQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'music',
            'Music',
            'assets/Images/musicicon.png',
            Colors.red,
            musicQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'mythology',
            'Mythology',
            'assets/Images/mythology.png',
            Colors.orange,
            mythologyQuestions,
          ),
        ),

        // Add more cards in same way...
      ],
    ),
  );
}

Widget horizontalPlanetSubjectRow(BuildContext context) {
  return SizedBox(
    height: 160, // Equal height for square shape
    child: ListView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        SizedBox(
          width: 160,
          child:  _buildSubjectCard(
            context,
            'earth',
            'Earth',
            'assets/Images/earth.png',
            Colors.red,
            earthQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'sun',
            'Sun',
            'assets/Images/sun (1).png',
            Colors.green,
            sunQuestions,
          ),
        ),
        SizedBox(
            width: 160,
            child: _buildSubjectCard(
              context,
              'jupiter',
              'Jupiter',
              'assets/Images/jupiter.png',
              Colors.deepPurple,
              jupiterQuestions,
            ),
        ),
        SizedBox(
            width: 160,
            child: _buildSubjectCard(
              context,
              'mars',
              'Mars',
              'assets/Images/mars.png',
              Colors.blue,
              marsQuestions,
            ),
        ),
        SizedBox(
            width: 160,
            child: _buildSubjectCard(
              context,
              'saturn',
              'Saturn',
              'assets/Images/saturn (1).png',
              Colors.orange,
              saturnQuestions,
            ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'venus',
            'Venus',
            'assets/Images/venus.png',
            Colors.blueGrey,
            venusQuestions,
          ),
        ),
        SizedBox(
            width: 160,
            child: _buildSubjectCard(
              context,
              'mercury',
              'Mercury',
              'assets/Images/mercury.png',
              Colors.deepOrange,
              mercuryQuestions,
            ),
        ),
        SizedBox(
            width: 160,
            child: _buildSubjectCard(
              context,
              'moon',
              'Moon',
              'assets/Images/moon.png',
              Colors.pink,
              moonQuestions,
            ),
        ),
        SizedBox(
            width: 160,
            child: _buildSubjectCard(
              context,
              'uranus',
              'Uranus',
              'assets/Images/uranus.png',
              Colors.lightBlueAccent,
              uranusQuestions,
            ),
        ),
        SizedBox(
            width: 160,
            child:  _buildSubjectCard(
              context,
              'neptune',
              'Neptune',
              'assets/Images/naptune.png',
              Colors.purpleAccent,
              neptuneQuestions,
            ),
        ),
        SizedBox(
            width: 160,
            child: _buildSubjectCard(
              context,
              'pluto',
              'Pluto',
              'assets/Images/pluto.png',
              Colors.orange,
              plutoQuestions,
            ),
        ),

        // Add more cards in same way...
      ],
    ),
  );
}


Widget horizontalSportsSubjectRow(BuildContext context) {
  return SizedBox(
    height: 160, // Equal height for square shape
    child: ListView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'cricket',
            'Cricket',
            'assets/Images/cricket.png',
            Colors.purple,
            cricketQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'hockey',
            'Hockey',
            'assets/Images/hocky.png',
            Colors.blue,
            hockeyQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'football',
            'Football',
            'assets/Images/football.png',
            Colors.deepPurple,
            footballQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'tennis',
            'Tennis',
            'assets/Images/tennis.png',
            Colors.yellow,
            tennisQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child:  _buildSubjectCard(
            context,
            'chess',
            'Chess',
            'assets/Images/chess.png',
            Colors.orange,
            chessQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'carrom',
            'Carrom',
            'assets/Images/carrom.png',
            Colors.pinkAccent,
            carromQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'baseball',
            'Baseball',
            'assets/Images/baseball.png',
            Colors.red,
            baseballQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'volleyball',
            'Volleyball',
            'assets/Images/vollyball.png',
            Colors.cyanAccent,
            volleyballQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'basketball',
            'Basketball',
            'assets/Images/basketball.png',
            Colors.orange,
            basketballQuestions,
          ),
        ),












        // Add more cards in same way...
      ],
    ),
  );
}

Widget horizontalInviromentSubjectRow(BuildContext context) {
  return SizedBox(
    height: 160, // Equal height for square shape
    child: ListView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'human',
            'Human',
            'assets/Images/human.png',
            Colors.redAccent,
            humanQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'animal',
            'Animal',
            'assets/Images/animals.png',
            Colors.purple,
            animalQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child:  _buildSubjectCard(
            context,
            'birds',
            'Birds',
            'assets/Images/bird.png',
            Colors.yellow,
            birdsQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'tree',
            'Tree',
            'assets/Images/tree.png',
            Colors.blue,
            treeQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child:  _buildSubjectCard(
            context,
            'forest',
            'Forest',
            'assets/Images/forest.png',
            Colors.orange,
            forestQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'river',
            'River',
            'assets/Images/river.png',
            Colors.green,
            riverQuestions,
          ),
        ),
        SizedBox(
          width: 160,
          child: _buildSubjectCard(
            context,
            'nature',
            'Nature',
            'assets/Images/forest.png',
            Colors.amber,
            natureQuestions,
          ),
        ),



        // Add more cards in same way...
      ],
    ),
  );
}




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
  );}