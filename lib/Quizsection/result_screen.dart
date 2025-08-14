// Result Screen
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quiztime_application/Quizsection/quiz_screen.dart';
import 'package:quiztime_application/Quizsection/welcome_screen.dart';




class ResultScreen extends StatelessWidget {
  final int score;
  final int totalQuestions;
  final String subjectName;
  final Color subjectColor;




  const ResultScreen({
    Key? key,
    required this.score,
    required this.totalQuestions,
    required this.subjectName,
    required this.subjectColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final percentage = (score / totalQuestions) * 100;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [subjectColor.withOpacity(0.7), subjectColor],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$subjectName Quiz Result',
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 200,
                    height: 200,
                    child: CircularProgressIndicator(
                      value: score / totalQuestions,
                      strokeWidth: 15,
                      backgroundColor: Colors.white.withOpacity(0.5),
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.green),
                    ),
                  ),
                  Column(
                    children: [
                      Text(
                        '${percentage.toInt()}%',
                        style: const TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        '$score/$totalQuestions',
                        style: const TextStyle(
                          fontSize: 20,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: subjectColor,
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      textStyle: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (context) => QuizScreen(
                            subjectName: subjectName,
                            subjectColor: subjectColor,
                            questions: subjectName == 'Science' ? scienceQuestions :
                            subjectName == 'Physics' ? physicsQuestions :
                            subjectName == 'Technology' ? technologyQuestions :
                            historyQuestions, subject: subjectName,
                          ),
                        ),
                      );
                    },
                    child: const Text('Try Again'),
                  ),
                  const SizedBox(width: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      textStyle: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (context) => const WelcomeScreen(),
                        ),
                      );
                    },
                    child: const Text('Home'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Questions for General Subject
final List<Map<String, dynamic>> scienceQuestions = [
  {
    'question': 'Which gas do plants absorb from the atmosphere?',
    'options': ['Oxygen', 'Carbon Dioxide', 'Nitrogen', 'Hydrogen'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the chemical symbol for gold?',
    'options': ['Go', 'Gd', 'Au', 'Ag'],
    'correctIndex': 2,
  },
  {
    'question': 'Which of these is NOT a state of matter?',
    'options': ['Solid', 'Liquid', 'Gas', 'Energy'],
    'correctIndex': 3,
  },
  {
    'question': 'What is the largest organ in the human body?',
    'options': ['Heart', 'Liver', 'Skin', 'Brain'],
    'correctIndex': 2,
  },
  {
    'question': 'Which vitamin is produced when your skin is exposed to sunlight?',
    'options': ['Vitamin A', 'Vitamin C', 'Vitamin D', 'Vitamin K'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the process called when plants convert light energy to chemical energy?',
    'options': ['Photosynthesis', 'Respiration', 'Fermentation', 'Digestion'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the smallest unit of life?',
    'options': ['Atom', 'Cell', 'Molecule', 'Organ'],
    'correctIndex': 1,
  },
  {
    'question': 'Which blood type is known as the universal donor?',
    'options': ['Type A', 'Type B', 'Type AB', 'Type O'],
    'correctIndex': 3,
  },
  {
    'question': 'What is the hardest natural substance on Earth?',
    'options': ['Diamond', 'Platinum', 'Titanium', 'Graphene'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the main component of the Earth\'s atmosphere?',
    'options': ['Oxygen', 'Carbon Dioxide', 'Nitrogen', 'Hydrogen'],
    'correctIndex': 2,
  },
];

final List<Map<String, dynamic>> physicsQuestions = [
  {
    'question': 'What is the SI unit of force?',
    'options': ['Joule', 'Newton', 'Watt', 'Pascal'],
    'correctIndex': 1,
  },
  {
    'question': 'Which scientist proposed the theory of relativity?',
    'options': ['Isaac Newton', 'Albert Einstein', 'Nikola Tesla', 'Marie Curie'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the speed of light in vacuum?',
    'options': ['300,000 km/s', '3,000 km/s', '30,000 km/s', '3,000,000 km/s'],
    'correctIndex': 0,
  },
  {
    'question': 'Which particle has no electric charge?',
    'options': ['Proton', 'Electron', 'Neutron', 'Positron'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the fundamental unit of electric current?',
    'options': ['Volt', 'Watt', 'Ampere', 'Ohm'],
    'correctIndex': 2,
  },
  {
    'question': 'Which law states that energy cannot be created or destroyed?',
    'options': ['Newton\'s First Law', 'Law of Conservation of Energy', 'Ohm\'s Law', 'Coulomb\'s Law'],
    'correctIndex': 1,
  },
  {
    'question': 'Which color of light has the longest wavelength?',
    'options': ['Blue', 'Green', 'Yellow', 'Red'],
    'correctIndex': 3,
  },
  {
    'question': 'What is the unit of electrical resistance?',
    'options': ['Ohm', 'Ampere', 'Volt', 'Watt'],
    'correctIndex': 0,
  },
  {
    'question': 'Which physicist developed the three laws of motion?',
    'options': ['Albert Einstein', 'Galileo Galilei', 'Isaac Newton', 'Stephen Hawking'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the acceleration due to gravity on Earth?',
    'options': ['9.8 m/s²', '5.6 m/s²', '12.1 m/s²', '7.2 m/s²'],
    'correctIndex': 0,
  },
];

final List<Map<String, dynamic>> technologyQuestions = [
  {
    'question': 'What does CPU stand for?',
    'options': ['Central Processing Unit', 'Computer Personal Unit', 'Central Program Utility', 'Core Processing Unit'],
    'correctIndex': 0,
  },
  {
    'question': 'Which company developed the iPhone?',
    'options': ['Microsoft', 'Google', 'Apple', 'Samsung'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the main programming language used for Android app development?',
    'options': ['Swift', 'C#', 'Java/Kotlin', 'Python'],
    'correctIndex': 2,
  },
  {
    'question': 'What does HTML stand for?',
    'options': ['Hyper Text Markup Language', 'High Tech Multi Language', 'Hyper Transfer Markup Language', 'Home Tool Markup Language'],
    'correctIndex': 0,
  },
  {
    'question': 'Which of these is a version control system?',
    'options': ['MySQL', 'Git', 'Docker', 'Kubernetes'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the function of RAM in a computer?',
    'options': ['Permanent storage', 'Temporary memory', 'Processing calculations', 'Network connectivity'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the most widely used mobile operating system?',
    'options': ['iOS', 'Android', 'Windows', 'BlackBerry OS'],
    'correctIndex': 1,
  },
  {
    'question': 'Which programming language is often called the "mother of all languages"?',
    'options': ['Java', 'Python', 'C', 'JavaScript'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the standard language for querying databases?',
    'options': ['XML', 'HTML', 'SQL', 'CSS'],
    'correctIndex': 2,
  },
  {
    'question': 'What does IoT stand for?',
    'options': ['Internet of Things', 'Integrated Online Technology', 'Input Output Transfer', 'Internal Operation Terminals'],
    'correctIndex': 0,
  },
];

final List<Map<String, dynamic>> historyQuestions = [
  {
    'question': 'Who was the first President of the United States?',
    'options': ['Thomas Jefferson', 'George Washington', 'Abraham Lincoln', 'John Adams'],
    'correctIndex': 1,
  },
  {
    'question': 'In which year did World War II end?',
    'options': ['1943', '1945', '1947', '1950'],
    'correctIndex': 1,
  },
  {
    'question': 'Which ancient civilization built the pyramids of Giza?',
    'options': ['Mayans', 'Romans', 'Egyptians', 'Greeks'],
    'correctIndex': 2,
  },
  {
    'question': 'Who wrote the "I Have a Dream" speech?',
    'options': ['Malcolm X', 'Martin Luther King Jr.', 'Nelson Mandela', 'Barack Obama'],
    'correctIndex': 1,
  },
  {
    'question': 'What year did the Berlin Wall fall?',
    'options': ['1989', '1991', '1987', '1993'],
    'correctIndex': 0,
  },
  {
    'question': 'Which empire was founded by Genghis Khan?',
    'options': ['Roman Empire', 'Ottoman Empire', 'Mongol Empire', 'Byzantine Empire'],
    'correctIndex': 2,
  },
  {
    'question': 'What was the Renaissance?',
    'options': ['A religious movement', 'A cultural movement', 'A political revolution', 'A military campaign'],
    'correctIndex': 1,
  },
  {
    'question': 'Who was the first woman to fly solo across the Atlantic Ocean?',
    'options': ['Amelia Earhart', 'Bessie Coleman', 'Harriet Quimby', 'Jacqueline Cochran'],
    'correctIndex': 0,
  },
  {
    'question': 'In which year did India gain independence from British rule?',
    'options': ['1945', '1947', '1950', '1942'],
    'correctIndex': 1,
  },
  {
    'question': 'Which treaty ended World War I?',
    'options': ['Treaty of Paris', 'Treaty of Versailles', 'Treaty of Tordesillas', 'Treaty of Westphalia'],
    'correctIndex': 1,
  },
];
final List<Map<String, dynamic>> computerQuestions = [
  {
    'question': 'What does CPU stand for?',
    'options': ['Central Processing Unit', 'Computer Personal Unit', 'Central Process Unit', 'Control Processing Unit'],
    'correctIndex': 0,
  },
  {
    'question': 'Which part of the computer is considered the brain?',
    'options': ['RAM', 'CPU', 'Hard Drive', 'Motherboard'],
    'correctIndex': 1,
  },
  {
    'question': 'What does RAM stand for?',
    'options': ['Read Access Memory', 'Random Access Memory', 'Run All Memory', 'Real-time Access Memory'],
    'correctIndex': 1,
  },
  {
    'question': 'Which device is used to display output?',
    'options': ['Mouse', 'Scanner', 'Monitor', 'Keyboard'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the function of an operating system?',
    'options': ['Provides power', 'Connects to the internet', 'Manages hardware and software', 'Controls monitor display'],
    'correctIndex': 2,
  },
  {
    'question': 'Which of the following is a web browser?',
    'options': ['Linux', 'Google Chrome', 'Microsoft Word', 'Python'],
    'correctIndex': 1,
  },
  {
    'question': 'Which language is used to create websites?',
    'options': ['Python', 'C++', 'HTML', 'Java'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the main storage device in a computer?',
    'options': ['Floppy', 'CD-ROM', 'Hard Drive', 'USB'],
    'correctIndex': 2,
  },
  {
    'question': 'Which key is used to delete text?',
    'options': ['Ctrl', 'Alt', 'Delete', 'Shift'],
    'correctIndex': 2,
  },
  {
    'question': 'Which company developed Windows OS?',
    'options': ['Apple', 'IBM', 'Google', 'Microsoft'],
    'correctIndex': 3,
  },
];
final List<Map<String, dynamic>> gkQuestions = [
  {
    'question': 'Which is the largest continent in the world?',
    'options': ['Africa', 'Asia', 'Europe', 'Australia'],
    'correctIndex': 1,
  },
  {
    'question': 'Who is the President of India in 2024?',
    'options': ['Droupadi Murmu', 'Narendra Modi', 'Amit Shah', 'Rahul Gandhi'],
    'correctIndex': 0,
  },
  {
    'question': 'Which is the longest river in the world?',
    'options': ['Amazon', 'Yangtze', 'Nile', 'Ganges'],
    'correctIndex': 2,
  },
  {
    'question': 'Which country is known as the Land of Rising Sun?',
    'options': ['China', 'India', 'Japan', 'Thailand'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the capital of Australia?',
    'options': ['Sydney', 'Melbourne', 'Canberra', 'Brisbane'],
    'correctIndex': 2,
  },
  {
    'question': 'In which year did India gain independence?',
    'options': ['1945', '1947', '1950', '1942'],
    'correctIndex': 1,
  },
  {
    'question': 'Which is the smallest country in the world?',
    'options': ['Vatican City', 'Maldives', 'Monaco', 'Nauru'],
    'correctIndex': 0,
  },
  {
    'question': 'Which Indian city is known as the Pink City?',
    'options': ['Udaipur', 'Jaipur', 'Jodhpur', 'Agra'],
    'correctIndex': 1,
  },
  {
    'question': 'Who wrote the Indian National Anthem?',
    'options': ['Bankim Chandra Chatterjee', 'Sarojini Naidu', 'Rabindranath Tagore', 'Mahatma Gandhi'],
    'correctIndex': 2,
  },
  {
    'question': 'Which planet is known as the Red Planet?',
    'options': ['Mars', 'Venus', 'Saturn', 'Mercury'],
    'correctIndex': 0,
  },
];
final List<Map<String, dynamic>> spaceQuestions = [
  {
    'question': 'Which is the largest planet in the solar system?',
    'options': ['Earth', 'Saturn', 'Jupiter', 'Neptune'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the name of our galaxy?',
    'options': ['Andromeda', 'Milky Way', 'Orion', 'Cosmos'],
    'correctIndex': 1,
  },
  {
    'question': 'Who was the first person to walk on the Moon?',
    'options': ['Yuri Gagarin', 'Neil Armstrong', 'Buzz Aldrin', 'Kalpana Chawla'],
    'correctIndex': 1,
  },
  {
    'question': 'Which planet has rings around it?',
    'options': ['Jupiter', 'Uranus', 'Saturn', 'Mars'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the Sun mainly made of?',
    'options': ['Oxygen', 'Hydrogen', 'Helium', 'Carbon'],
    'correctIndex': 1,
  },
  {
    'question': 'Which is the closest planet to the Sun?',
    'options': ['Earth', 'Venus', 'Mercury', 'Mars'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the shape of Earth\'s orbit?',
    'options': ['Circular', 'Elliptical', 'Parabolic', 'Spiral'],
    'correctIndex': 1,
  },
  {
    'question': 'How long does Earth take to orbit the Sun?',
    'options': ['24 hours', '30 days', '365 days', '12 hours'],
    'correctIndex': 2,
  },
  {
    'question': 'Which planet is known as Earth’s twin?',
    'options': ['Mars', 'Venus', 'Jupiter', 'Neptune'],
    'correctIndex': 1,
  },
  {
    'question': 'What does a light-year measure?',
    'options': ['Time', 'Distance', 'Speed', 'Mass'],
    'correctIndex': 1,
  },
];
final List<Map<String, dynamic>> animalQuestions = [
  {
    'question': 'Which animal is known as the King of the Jungle?',
    'options': ['Tiger', 'Elephant', 'Lion', 'Leopard'],
    'correctIndex': 2,
  },
  {
    'question': 'Which is the largest mammal in the world?',
    'options': ['Elephant', 'Giraffe', 'Blue Whale', 'Hippopotamus'],
    'correctIndex': 2,
  },
  {
    'question': 'Which animal lays eggs?',
    'options': ['Cow', 'Whale', 'Kangaroo', 'Duck'],
    'correctIndex': 3,
  },
  {
    'question': 'Which bird is known for its colorful feathers?',
    'options': ['Peacock', 'Sparrow', 'Eagle', 'Crow'],
    'correctIndex': 0,
  },
  {
    'question': 'Which animal is the fastest on land?',
    'options': ['Tiger', 'Cheetah', 'Horse', 'Leopard'],
    'correctIndex': 1,
  },
  {
    'question': 'Which insect produces honey?',
    'options': ['Bee', 'Ant', 'Butterfly', 'Beetle'],
    'correctIndex': 0,
  },
  {
    'question': 'Which animal has a trunk?',
    'options': ['Rhino', 'Hippo', 'Elephant', 'Giraffe'],
    'correctIndex': 2,
  },
  {
    'question': 'Which of the following is a flightless bird?',
    'options': ['Parrot', 'Penguin', 'Eagle', 'Swan'],
    'correctIndex': 1,
  },
  {
    'question': 'What do herbivores eat?',
    'options': ['Meat', 'Fruits and plants', 'Insects', 'Fish'],
    'correctIndex': 1,
  },
  {
    'question': 'Which animal is known to have a very good memory?',
    'options': ['Cat', 'Dog', 'Elephant', 'Horse'],
    'correctIndex': 2,
  },
];
final List<Map<String, dynamic>> englishQuestions = [
  {
    'question': 'What is the synonym of "Happy"?',
    'options': ['Sad', 'Joyful', 'Angry', 'Tired'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the antonym of "Beautiful"?',
    'options': ['Ugly', 'Pretty', 'Smart', 'Soft'],
    'correctIndex': 0,
  },
  {
    'question': 'Choose the correct spelling:',
    'options': ['Accomodate', 'Acommodate', 'Accommodate', 'Acomodate'],
    'correctIndex': 2,
  },
  {
    'question': 'Identify the verb in the sentence: "She runs every morning."',
    'options': ['She', 'Runs', 'Every', 'Morning'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the plural of "Child"?',
    'options': ['Childs', 'Children', 'Childes', 'Childer'],
    'correctIndex': 1,
  },
  {
    'question': 'Choose the correct article: ___ apple a day keeps the doctor away.',
    'options': ['A', 'An', 'The', 'No article'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the opposite of "Fast"?',
    'options': ['Speed', 'Quick', 'Slow', 'Swift'],
    'correctIndex': 2,
  },
  {
    'question': 'Which of the following is a noun?',
    'options': ['Quickly', 'Running', 'Honesty', 'Blue'],
    'correctIndex': 2,
  },
  {
    'question': 'Choose the correct past tense of "Go":',
    'options': ['Goed', 'Went', 'Gone', 'Go'],
    'correctIndex': 1,
  },
  {
    'question': 'Which sentence is grammatically correct?',
    'options': ['He go to school.', 'He goes to school.', 'He going to school.', 'He gone to school.'],
    'correctIndex': 1,
  },
];
final List<Map<String, dynamic>> mathsQuestions = [
  {
    'question': 'What is 12 × 8?',
    'options': ['96', '88', '86', '98'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the square root of 144?',
    'options': ['12', '14', '10', '16'],
    'correctIndex': 0,
  },
  {
    'question': 'What is 25% of 200?',
    'options': ['25', '40', '50', '75'],
    'correctIndex': 2,
  },
  {
    'question': 'What comes next in the series: 2, 4, 8, 16, __?',
    'options': ['18', '24', '32', '20'],
    'correctIndex': 2,
  },
  {
    'question': 'What is 9 squared?',
    'options': ['81', '72', '99', '18'],
    'correctIndex': 0,
  },
  {
    'question': 'What is 100 ÷ 4?',
    'options': ['25', '30', '20', '22'],
    'correctIndex': 0,
  },
  {
    'question': 'If a triangle has angles 90°, 45°, and ___°, what is the third angle?',
    'options': ['30', '45', '60', '90'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the value of π (pi) approximately?',
    'options': ['3.14', '2.14', '1.41', '4.13'],
    'correctIndex': 0,
  },
  {
    'question': 'What is 7 × 7?',
    'options': ['49', '56', '42', '63'],
    'correctIndex': 0,
  },
  {
    'question': 'Which is the smallest prime number?',
    'options': ['0', '1', '2', '3'],
    'correctIndex': 2,
  },
];
final List<Map<String, dynamic>> sportsQuestions = [
  {
    'question': 'How many players are there in a cricket team?',
    'options': ['10', '11', '12', '9'],
    'correctIndex': 1,
  },
  {
    'question': 'Which country won the FIFA World Cup 2022?',
    'options': ['France', 'Brazil', 'Argentina', 'Germany'],
    'correctIndex': 2,
  },
  {
    'question': 'What sport does Roger Federer play?',
    'options': ['Football', 'Tennis', 'Cricket', 'Hockey'],
    'correctIndex': 1,
  },
  {
    'question': 'Which game is known as the "king of sports"?',
    'options': ['Tennis', 'Cricket', 'Soccer', 'Basketball'],
    'correctIndex': 2,
  },
  {
    'question': 'Which Indian cricketer is known as the "Master Blaster"?',
    'options': ['Virat Kohli', 'Sachin Tendulkar', 'MS Dhoni', 'Kapil Dev'],
    'correctIndex': 1,
  },
  {
    'question': 'Which country hosts Wimbledon?',
    'options': ['USA', 'UK', 'Australia', 'France'],
    'correctIndex': 1,
  },
  {
    'question': 'In which sport is the term "Love" used?',
    'options': ['Football', 'Hockey', 'Tennis', 'Golf'],
    'correctIndex': 2,
  },
  {
    'question': 'How many Olympic rings are there?',
    'options': ['4', '5', '6', '7'],
    'correctIndex': 1,
  },
  {
    'question': 'Which athlete is known as the fastest man in the world?',
    'options': ['Usain Bolt', 'Carl Lewis', 'Yohan Blake', 'Tyson Gay'],
    'correctIndex': 0,
  },
  {
    'question': 'Which sport uses a shuttlecock?',
    'options': ['Table Tennis', 'Tennis', 'Badminton', 'Squash'],
    'correctIndex': 2,
  },
];
final List<Map<String, dynamic>> EarthQuestions = [
  {
    'question': 'How many players are there in a cricket team?',
    'options': ['10', '11', '12', '9'],
    'correctIndex': 1,
  },
  {
    'question': 'Which country won the FIFA World Cup 2022?',
    'options': ['France', 'Brazil', 'Argentina', 'Germany'],
    'correctIndex': 2,
  },
  {
    'question': 'What sport does Roger Federer play?',
    'options': ['Football', 'Tennis', 'Cricket', 'Hockey'],
    'correctIndex': 1,
  },
  {
    'question': 'Which game is known as the "king of sports"?',
    'options': ['Tennis', 'Cricket', 'Soccer', 'Basketball'],
    'correctIndex': 2,
  },
  {
    'question': 'Which Indian cricketer is known as the "Master Blaster"?',
    'options': ['Virat Kohli', 'Sachin Tendulkar', 'MS Dhoni', 'Kapil Dev'],
    'correctIndex': 1,
  },
  {
    'question': 'Which country hosts Wimbledon?',
    'options': ['USA', 'UK', 'Australia', 'France'],
    'correctIndex': 1,
  },
  {
    'question': 'In which sport is the term "Love" used?',
    'options': ['Football', 'Hockey', 'Tennis', 'Golf'],
    'correctIndex': 2,
  },
  {
    'question': 'How many Olympic rings are there?',
    'options': ['4', '5', '6', '7'],
    'correctIndex': 1,
  },
  {
    'question': 'Which athlete is known as the fastest man in the world?',
    'options': ['Usain Bolt', 'Carl Lewis', 'Yohan Blake', 'Tyson Gay'],
    'correctIndex': 0,
  },
  {
    'question': 'Which sport uses a shuttlecock?',
    'options': ['Table Tennis', 'Tennis', 'Badminton', 'Squash'],
    'correctIndex': 2,
  },
];


// Questions For programing language


final List<Map<String, dynamic>> javaQuestions = [
  {
    'question': 'Which keyword is used to define a class in Java?',
    'options': ['define', 'class', 'structure', 'new'],
    'correctIndex': 1,
  },
  {
    'question': 'Which method is the entry point of a Java program?',
    'options': ['start()', 'init()', 'main()', 'run()'],
    'correctIndex': 2,
  },
  {
    'question': 'Which keyword is used for inheritance in Java?',
    'options': ['inherits', 'extends', 'implements', 'super'],
    'correctIndex': 1,
  },
  {
    'question': 'Which is not a Java access modifier?',
    'options': ['private', 'protected', 'internal', 'public'],
    'correctIndex': 2,
  },
  {
    'question': 'Java is a ____ language.',
    'options': ['procedural', 'scripting', 'object-oriented', 'markup'],
    'correctIndex': 2,
  },
  {
    'question': 'Which collection class allows you to grow or shrink its size?',
    'options': ['Array', 'ArrayList', 'HashMap', 'LinkedList'],
    'correctIndex': 1,
  },
  {
    'question': 'Which keyword is used to create an object?',
    'options': ['create', 'new', 'make', 'object'],
    'correctIndex': 1,
  },
  {
    'question': 'What does JVM stand for?',
    'options': ['Java Visual Machine', 'Java Virtual Machine', 'Java Verified Machine', 'Java Value Model'],
    'correctIndex': 1,
  },
  {
    'question': 'Which exception is unchecked?',
    'options': ['IOException', 'SQLException', 'NullPointerException', 'FileNotFoundException'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the default value of int in Java?',
    'options': ['0', 'null', 'undefined', 'NaN'],
    'correctIndex': 0,
  },
];
final List<Map<String, dynamic>> pythonQuestions = [
  {
    'question': 'Which keyword is used to define a function in Python?',
    'options': ['def', 'func', 'function', 'define'],
    'correctIndex': 0,
  },
  {
    'question': 'What data type is the result of: type("Hello")?',
    'options': ['int', 'str', 'bool', 'float'],
    'correctIndex': 1,
  },
  {
    'question': 'Which of the following is a Python tuple?',
    'options': ['[1, 2, 3]', '{1, 2, 3}', '(1, 2, 3)', '<1, 2, 3>'],
    'correctIndex': 2,
  },
  {
    'question': 'Which symbol is used to comment a single line in Python?',
    'options': ['//', '--', '#', '/*'],
    'correctIndex': 2,
  },
  {
    'question': 'How do you start a for loop in Python?',
    'options': ['for i in range(5):', 'foreach i in range(5)', 'for(i=0;i<5;i++)', 'loop i to 5'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the output of print(2 ** 3)?',
    'options': ['6', '8', '9', '5'],
    'correctIndex': 1,
  },
  {
    'question': 'Which keyword is used to handle exceptions?',
    'options': ['try', 'except', 'catch', 'error'],
    'correctIndex': 1,
  },
  {
    'question': 'What will `len("Python")` return?',
    'options': ['5', '6', '7', '0'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the correct file extension for Python files?',
    'options': ['.py', '.pt', '.pyt', '.python'],
    'correctIndex': 0,
  },
  {
    'question': 'Which of these is a mutable data type?',
    'options': ['tuple', 'str', 'list', 'int'],
    'correctIndex': 2,
  },
];

final List<Map<String, dynamic>> htmlQuestions = [
  {
    'question': 'What does HTML stand for?',
    'options': [
      'HyperText Markup Language',
      'Home Tool Markup Language',
      'Hyperlinks and Text Markup Language',
      'Hyper Tag Markup Language'
    ],
    'correctIndex': 0,
  },
  {
    'question': 'Which HTML tag is used to define a hyperlink?',
    'options': ['<a>', '<link>', '<href>', '<hyperlink>'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the correct HTML element for inserting a line break?',
    'options': ['<break>', '<br>', '<lb>', '<hr>'],
    'correctIndex': 1,
  },
  {
    'question': 'Which attribute specifies an image source in HTML?',
    'options': ['alt', 'src', 'link', 'href'],
    'correctIndex': 1,
  },
  {
    'question': 'Which tag is used to display a numbered list?',
    'options': ['<ul>', '<ol>', '<li>', '<dl>'],
    'correctIndex': 1,
  },
  {
    'question': 'What tag is used to define the largest heading in HTML?',
    'options': ['<h1>', '<heading>', '<head>', '<h6>'],
    'correctIndex': 0,
  },
  {
    'question': 'Which tag is used for creating a table row?',
    'options': ['<tr>', '<td>', '<th>', '<row>'],
    'correctIndex': 0,
  },
  {
    'question': 'What tag is used to define an unordered list?',
    'options': ['<ol>', '<ul>', '<li>', '<list>'],
    'correctIndex': 1,
  },
  {
    'question': 'What HTML element is used for the document title?',
    'options': ['<meta>', '<title>', '<head>', '<header>'],
    'correctIndex': 1,
  },
  {
    'question': 'What does the <em> tag do?',
    'options': ['Emphasizes text', 'Embeds a link', 'Adds email', 'Makes text bold'],
    'correctIndex': 0,
  },
];
final List<Map<String, dynamic>> cssQuestions = [
  {
    'question': 'What does CSS stand for?',
    'options': [
      'Creative Style Sheets',
      'Cascading Style Sheets',
      'Computer Style Sheets',
      'Colorful Style Sheets'
    ],
    'correctIndex': 1,
  },
  {
    'question': 'Which property is used to change the background color?',
    'options': ['color', 'bgcolor', 'background-color', 'background'],
    'correctIndex': 2,
  },
  {
    'question': 'Which property controls the text size?',
    'options': ['font-size', 'text-size', 'font', 'text-style'],
    'correctIndex': 0,
  },
  {
    'question': 'How do you make text bold in CSS?',
    'options': ['font-weight: bold;', 'text-style: bold;', 'bold: true;', 'font-bold: yes;'],
    'correctIndex': 0,
  },
  {
    'question': 'How do you select an element with ID "main"?',
    'options': ['.main', '#main', '*main', '@ main'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the default position value in CSS?',
    'options': ['relative', 'static', 'absolute', 'fixed'],
    'correctIndex': 1,
  },
  {
    'question': 'Which CSS property is used to change the font of text?',
    'options': ['text-style', 'font-style', 'font-family', 'font-weight'],
    'correctIndex': 2,
  },
  {
    'question': 'Which unit is relative to the font-size of the element?',
    'options': ['px', 'pt', 'em', '%'],
    'correctIndex': 2,
  },
  {
    'question': 'What symbol is used for a class selector in CSS?',
    'options': ['#', '.', '*', '@'],
    'correctIndex': 1,
  },
  {
    'question': 'Which property adds space inside an element’s border?',
    'options': ['margin', 'padding', 'border-spacing', 'space'],
    'correctIndex': 1,
  },
];
final List<Map<String, dynamic>> reactQuestions = [
  {
    'question': 'What is React?',
    'options': [
      'A database',
      'A JavaScript library',
      'A CSS framework',
      'A server-side language'
    ],
    'correctIndex': 1,
  },
  {
    'question': 'Who developed React?',
    'options': ['Google', 'Facebook', 'Twitter', 'Microsoft'],
    'correctIndex': 1,
  },
  {
    'question': 'What is JSX?',
    'options': [
      'A template engine',
      'An extension of JavaScript',
      'A file type',
      'A stylesheet'
    ],
    'correctIndex': 1,
  },
  {
    'question': 'What hook is used for state management in functional components?',
    'options': ['useEffect', 'useState', 'useContext', 'useReducer'],
    'correctIndex': 1,
  },
  {
    'question': 'Which method is used to render React content?',
    'options': ['ReactDOM.render()', 'React.render()', 'RenderDOM()', 'DOMReact()'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the virtual DOM?',
    'options': [
      'A copy of the database',
      'A lightweight copy of the real DOM',
      'A CSS element',
      'A server element'
    ],
    'correctIndex': 1,
  },
  {
    'question': 'How do you pass data to child components?',
    'options': ['with props', 'with state', 'with hooks', 'with methods'],
    'correctIndex': 0,
  },
  {
    'question': 'Which hook runs side effects?',
    'options': ['useState', 'useEffect', 'useMemo', 'useCallback'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the purpose of keys in lists?',
    'options': ['Styling', 'Uniqueness', 'Sorting', 'Highlighting'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the default port for React app?',
    'options': ['8080', '3000', '4200', '8000'],
    'correctIndex': 1,
  },
];
final List<Map<String, dynamic>> javascriptQuestions = [
  {
    'question': 'What is JavaScript primarily used for?',
    'options': [
      'Server-side scripting',
      'Game development',
      'Web development',
      'Database design'
    ],
    'correctIndex': 2,
  },
  {
    'question': 'Which keyword is used to declare a variable in JavaScript?',
    'options': ['var', 'int', 'let', 'both var and let'],
    'correctIndex': 3,
  },
  {
    'question': 'Which method converts JSON to a JavaScript object?',
    'options': ['JSON.parse()', 'JSON.stringify()', 'parse.JSON()', 'objectify()'],
    'correctIndex': 0,
  },
  {
    'question': 'How do you write a comment in JavaScript?',
    'options': ['<!-- comment -->', '// comment', '# comment', '/* comment */'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the output of 2 + "2" in JavaScript?',
    'options': ['4', '22', 'NaN', 'undefined'],
    'correctIndex': 1,
  },
  {
    'question': 'Which company developed JavaScript?',
    'options': ['Microsoft', 'Netscape', 'Google', 'IBM'],
    'correctIndex': 1,
  },
  {
    'question': 'Which function is used to display alerts?',
    'options': ['alert()', 'prompt()', 'message()', 'display()'],
    'correctIndex': 0,
  },
  {
    'question': 'What type does typeof null return?',
    'options': ['null', 'undefined', 'object', 'string'],
    'correctIndex': 2,
  },
  {
    'question': 'Which symbol is used for strict equality?',
    'options': ['==', '=', '!=', '==='],
    'correctIndex': 3,
  },
  {
    'question': 'Which object represents the browser window?',
    'options': ['document', 'window', 'navigator', 'screen'],
    'correctIndex': 1,
  },
];
final List<Map<String, dynamic>> cppQuestions = [
  {
    'question': 'Who developed C++?',
    'options': ['Bjarne Stroustrup', 'James Gosling', 'Dennis Ritchie', 'Guido van Rossum'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the correct file extension for C++?',
    'options': ['.cpl', '.cp', '.c++', '.cpp'],
    'correctIndex': 3,
  },
  {
    'question': 'Which concept allows using the same function name with different parameters?',
    'options': ['Inheritance', 'Encapsulation', 'Overloading', 'Abstraction'],
    'correctIndex': 2,
  },
  {
    'question': 'Which keyword is used to create an object?',
    'options': ['object', 'define', 'new', 'create'],
    'correctIndex': 2,
  },
  {
    'question': 'Which operator is used to access members of a class?',
    'options': ['->', '.', '::', '#'],
    'correctIndex': 1,
  },
  {
    'question': 'Which of the following is a correct constructor declaration?',
    'options': ['void Constructor()', 'int Constructor()', 'Constructor()', 'class Constructor()'],
    'correctIndex': 2,
  },
  {
    'question': 'What does STL stand for in C++?',
    'options': ['Standard Type Library', 'System Template Library', 'Standard Template Library', 'Static Template Library'],
    'correctIndex': 2,
  },
  {
    'question': 'What is used to dynamically allocate memory in C++?',
    'options': ['malloc', 'alloc', 'new', 'init'],
    'correctIndex': 2,
  },
  {
    'question': 'Which of the following is not a basic data type in C++?',
    'options': ['int', 'float', 'real', 'char'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the return type of the main() function in C++?',
    'options': ['void', 'int', 'float', 'char'],
    'correctIndex': 1,
  },
];
final List<Map<String, dynamic>> cQuestions = [
  {
    'question': 'Who is the creator of the C language?',
    'options': ['Bjarne Stroustrup', 'James Gosling', 'Dennis Ritchie', 'Ken Thompson'],
    'correctIndex': 2,
  },
  {
    'question': 'Which symbol is used to end a statement in C?',
    'options': ['.', ';', ':', ','],
    'correctIndex': 1,
  },
  {
    'question': 'Which function is used to print output in C?',
    'options': ['print()', 'echo()', 'printf()', 'display()'],
    'correctIndex': 2,
  },
  {
    'question': 'Which keyword is used to define a constant in C?',
    'options': ['const', 'define', '#define', 'final'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the correct format specifier for integer?',
    'options': ['%d', '%f', '%c', '%s'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the default return type of the main function?',
    'options': ['void', 'int', 'float', 'char'],
    'correctIndex': 1,
  },
  {
    'question': 'Which of the following is a loop in C?',
    'options': ['repeat', 'for', 'foreach', 'loop'],
    'correctIndex': 1,
  },
  {
    'question': 'How do you start a multiline comment in C?',
    'options': ['//', '##', '/*', '--'],
    'correctIndex': 2,
  },
  {
    'question': 'Which header file is required for input/output functions?',
    'options': ['input.h', 'conio.h', 'stdio.h', 'iostream'],
    'correctIndex': 2,
  },
  {
    'question': 'Which of the following is a valid variable name?',
    'options': ['2value', 'value_2', 'value-2', 'value.2'],
    'correctIndex': 1,
  },
];
final List<Map<String, dynamic>> rubyOnRailsQuestions = [
  {
    'question': 'Ruby on Rails is a ______ framework.',
    'options': ['Front-end', 'Back-end', 'Full-stack', 'Database'],
    'correctIndex': 2,
  },
  {
    'question': 'Which language is Ruby on Rails written in?',
    'options': ['Python', 'Ruby', 'Java', 'PHP'],
    'correctIndex': 1,
  },
  {
    'question': 'What design pattern does Rails use?',
    'options': ['MVC', 'MVVM', 'MVP', 'REST'],
    'correctIndex': 0,
  },
  {
    'question': 'What does the "rake" command do?',
    'options': ['Run database queries', 'Manage assets', 'Run tasks', 'Start server'],
    'correctIndex': 2,
  },
  {
    'question': 'Which database is commonly used with Rails?',
    'options': ['MongoDB', 'PostgreSQL', 'SQLite', 'Oracle'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the default web server in Rails?',
    'options': ['Puma', 'Unicorn', 'Webrick', 'Apache'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the use of `gemfile`?',
    'options': ['To list dependencies', 'To create migrations', 'To define routes', 'To run tests'],
    'correctIndex': 0,
  },
  {
    'question': 'What command is used to create a new Rails project?',
    'options': ['rails new', 'rails init', 'rails start', 'ruby new'],
    'correctIndex': 0,
  },
  {
    'question': 'Which folder contains views in a Rails project?',
    'options': ['/models', '/views', '/controllers', '/db'],
    'correctIndex': 1,
  },
  {
    'question': 'Which extension do Rails templates typically use?',
    'options': ['.html.erb', '.html.rb', '.erb.rb', '.ejs'],
    'correctIndex': 0,
  },
];
final List<Map<String, dynamic>> mysqlDbQuestions = [
  {
    'question': 'Which SQL statement is used to retrieve data?',
    'options': ['GET', 'SELECT', 'RETRIEVE', 'SHOW'],
    'correctIndex': 1,
  },
  {
    'question': 'Which command is used to create a database?',
    'options': ['CREATE DB', 'NEW DB', 'CREATE DATABASE', 'MAKE DATABASE'],
    'correctIndex': 2,
  },
  {
    'question': 'Which clause is used to filter rows?',
    'options': ['WHERE', 'HAVING', 'ORDER', 'GROUP'],
    'correctIndex': 0,
  },
  {
    'question': 'Which function returns the current date?',
    'options': ['DATE()', 'NOW()', 'CURRDATE()', 'SYSDATE()'],
    'correctIndex': 1,
  },
  {
    'question': 'Which MySQL data type is used to store text?',
    'options': ['VARCHAR', 'TEXT', 'STRING', 'CHARACTER'],
    'correctIndex': 1,
  },
  {
    'question': 'What does PRIMARY KEY do?',
    'options': ['Duplicates rows', 'Links tables', 'Uniquely identifies rows', 'Sorts data'],
    'correctIndex': 2,
  },
  {
    'question': 'What is a foreign key?',
    'options': ['A unique value', 'A reference to another table', 'A primary key alias', 'An index'],
    'correctIndex': 1,
  },
  {
    'question': 'Which command deletes all rows from a table?',
    'options': ['REMOVE', 'DROP', 'DELETE', 'TRUNCATE'],
    'correctIndex': 3,
  },
  {
    'question': 'Which command changes the structure of a table?',
    'options': ['CHANGE', 'UPDATE', 'ALTER', 'RENAME'],
    'correctIndex': 2,
  },
  {
    'question': 'What does SQL stand for?',
    'options': ['Structured Query Language', 'Simple Query Language', 'Sequential Query Language', 'Standard Query Language'],
    'correctIndex': 0,
  },
];
final List<Map<String, dynamic>> swiftQuestions = [
  {
    'question': 'Swift is developed by which company?',
    'options': ['Microsoft', 'Google', 'Apple', 'IBM'],
    'correctIndex': 2,
  },
  {
    'question': 'Which platform is Swift primarily used for?',
    'options': ['Android', 'Windows', 'iOS', 'Web'],
    'correctIndex': 2,
  },
  {
    'question': 'Which keyword is used to declare a constant?',
    'options': ['let', 'const', 'var', 'define'],
    'correctIndex': 0,
  },
  {
    'question': 'What is used to define a function in Swift?',
    'options': ['func', 'function', 'define', 'method'],
    'correctIndex': 0,
  },
  {
    'question': 'Which symbol is used for string interpolation?',
    'options': ['@', '%', '#', '\\()'],
    'correctIndex': 3,
  },
  {
    'question': 'What is optional in Swift?',
    'options': ['Function', 'A variable that might be nil', 'String type', 'Loop'],
    'correctIndex': 1,
  },
  {
    'question': 'Which file extension does Swift use?',
    'options': ['.java', '.swift', '.ios', '.code'],
    'correctIndex': 1,
  },
  {
    'question': 'How do you print in Swift?',
    'options': ['echo()', 'print()', 'log()', 'write()'],
    'correctIndex': 1,
  },
  {
    'question': 'Which loop is not present in Swift?',
    'options': ['for-in', 'while', 'repeat-while', 'foreach'],
    'correctIndex': 3,
  },
  {
    'question': 'Which UI framework is built with Swift?',
    'options': ['UIKit', 'React Native', 'SwiftUI', 'Flutter'],
    'correctIndex': 2,
  },
];
final List<Map<String, dynamic>> goQuestions = [
  {
    'question': 'Go is developed by which company?',
    'options': ['Google', 'Apple', 'Microsoft', 'IBM'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the file extension of Go source files?',
    'options': ['.golang', '.go', '.g', '.gcode'],
    'correctIndex': 1,
  },
  {
    'question': 'Which keyword is used to define a function?',
    'options': ['func', 'function', 'def', 'fn'],
    'correctIndex': 0,
  },
  {
    'question': 'Which keyword is used for loops in Go?',
    'options': ['while', 'loop', 'for', 'repeat'],
    'correctIndex': 2,
  },
  {
    'question': 'How do you declare a variable in Go?',
    'options': ['let', 'var', 'int', 'define'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the entry point of a Go program?',
    'options': ['start()', 'main()', 'init()', 'begin()'],
    'correctIndex': 1,
  },
  {
    'question': 'Which of these is used to import packages?',
    'options': ['include', 'require', 'import', 'use'],
    'correctIndex': 2,
  },
  {
    'question': 'Go is a statically typed language. What does it mean?',
    'options': ['Types checked at compile time', 'Types change at runtime', 'No type system', 'Type depends on OS'],
    'correctIndex': 0,
  },
  {
    'question': 'Which keyword is used for concurrency in Go?',
    'options': ['async', 'thread', 'go', 'parallel'],
    'correctIndex': 2,
  },
  {
    'question': 'What is a goroutine?',
    'options': ['A type of error', 'A function running concurrently', 'A Go module', 'A data type'],
    'correctIndex': 1,
  },
];
final List<Map<String, dynamic>> dartQuestions = [
  {
    'question': 'Which framework uses Dart language?',
    'options': ['React Native', 'Flutter', 'Ionic', 'Xamarin'],
    'correctIndex': 1,
  },
  {
    'question': 'Who developed Dart?',
    'options': ['Microsoft', 'Apple', 'Google', 'Facebook'],
    'correctIndex': 2,
  },
  {
    'question': 'Which keyword is used to declare a variable in Dart?',
    'options': ['var', 'let', 'define', 'set'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the file extension of Dart files?',
    'options': ['.dart', '.drt', '.d', '.flutter'],
    'correctIndex': 0,
  },
  {
    'question': 'How do you print to console in Dart?',
    'options': ['print()', 'echo()', 'console.log()', 'show()'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the main() function in Dart?',
    'options': ['Starting point of app', 'Initializer', 'Debugger', 'Printer'],
    'correctIndex': 0,
  },
  {
    'question': 'What keyword is used for constants in Dart?',
    'options': ['final', 'let', 'static', 'const'],
    'correctIndex': 3,
  },
  {
    'question': 'Which operator is used for null-aware assignment?',
    'options': ['??=', '??', '!=', '=>'],
    'correctIndex': 0,
  },
  {
    'question': 'Which type system does Dart use?',
    'options': ['Dynamic', 'Static', 'Both', 'None'],
    'correctIndex': 2,
  },
  {
    'question': 'What is a widget in Flutter?',
    'options': ['UI Component', 'Database', 'API', 'Server'],
    'correctIndex': 0,
  },
];



// Question for Fun and Miscellaneous ,
final List<Map<String, dynamic>> movieQuestions = [
  {
    'question': 'Which movie won the Best Picture Oscar in 1994?',
    'options': ['Pulp Fiction', 'Forrest Gump', 'The Shawshank Redemption', 'Four Weddings and a Funeral'],
    'correctIndex': 1,
  },
  {
    'question': 'Who directed the movie "Inception"?',
    'options': ['James Cameron', 'Steven Spielberg', 'Christopher Nolan', 'Quentin Tarantino'],
    'correctIndex': 2,
  },
  {
    'question': 'Which movie features the character Jack Sparrow?',
    'options': ['Harry Potter', 'The Pirates of the Caribbean', 'Lord of the Rings', 'Narnia'],
    'correctIndex': 1,
  },
  {
    'question': 'Which film series includes the "Deathly Hallows"?',
    'options': ['Twilight', 'Harry Potter', 'Star Wars', 'Hunger Games'],
    'correctIndex': 1,
  },
  {
    'question': 'Which actor played the Joker in "The Dark Knight"?',
    'options': ['Heath Ledger', 'Joaquin Phoenix', 'Jared Leto', 'Christian Bale'],
    'correctIndex': 0,
  },
  {
    'question': 'Which movie is famous for the quote: "I’ll be back"?',
    'options': ['RoboCop', 'The Matrix', 'Terminator', 'Die Hard'],
    'correctIndex': 2,
  },
  {
    'question': 'Which animation studio made "Toy Story"?',
    'options': ['DreamWorks', 'Pixar', 'Disney', 'Illumination'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the highest-grossing movie of all time (as of 2023)?',
    'options': ['Titanic', 'Avatar', 'Endgame', 'The Lion King'],
    'correctIndex': 1,
  },
  {
    'question': 'Which movie is NOT a Marvel Studios production?',
    'options': ['Iron Man', 'The Batman', 'Avengers', 'Black Panther'],
    'correctIndex': 1,
  },
  {
    'question': 'Which movie is based on a sinking ship?',
    'options': ['Titanic', 'Inception', 'Interstellar', 'Aquaman'],
    'correctIndex': 0,
  },
];
final List<Map<String, dynamic>> bollywoodQuestions = [
  {
    'question': 'Who is known as the "King of Bollywood"?',
    'options': ['Salman Khan', 'Shah Rukh Khan', 'Aamir Khan', 'Ranbir Kapoor'],
    'correctIndex': 1,
  },
  {
    'question': 'Which Bollywood movie is based on the life of Mahatma Gandhi?',
    'options': ['Gandhi My Father', 'Lage Raho Munna Bhai', 'The Legend of Bhagat Singh', 'Swades'],
    'correctIndex': 0,
  },
  {
    'question': 'Which movie features the song "Kal Ho Naa Ho"?',
    'options': ['Kabhi Khushi Kabhie Gham', 'Kal Ho Naa Ho', 'Veer-Zaara', 'My Name is Khan'],
    'correctIndex': 1,
  },
  {
    'question': 'Who directed the film "Lagaan"?',
    'options': ['Karan Johar', 'Farhan Akhtar', 'Ashutosh Gowariker', 'Rajkumar Hirani'],
    'correctIndex': 2,
  },
  {
    'question': 'Which Bollywood film is set entirely in a train?',
    'options': ['Chennai Express', 'Dil Se', 'The Train', 'Jab We Met'],
    'correctIndex': 0,
  },
  {
    'question': 'Which actor played Munna Bhai in "Munna Bhai M.B.B.S"?',
    'options': ['Aamir Khan', 'Sanjay Dutt', 'Salman Khan', 'Akshay Kumar'],
    'correctIndex': 1,
  },
  {
    'question': 'Which is the first Bollywood movie to enter the 100 crore club?',
    'options': ['Ghajini', '3 Idiots', 'Dabangg', 'Om Shanti Om'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the real name of actor Sunny Deol?',
    'options': ['Ajay Singh Deol', 'Arun Deol', 'Suraj Deol', 'Rohit Deol'],
    'correctIndex': 0,
  },
  {
    'question': 'Which Bollywood movie was nominated for an Oscar?',
    'options': ['Lagaan', 'Swades', 'Taare Zameen Par', 'Barfi'],
    'correctIndex': 0,
  },
  {
    'question': 'Which Bollywood actress starred in "Piku"?',
    'options': ['Alia Bhatt', 'Kareena Kapoor', 'Deepika Padukone', 'Priyanka Chopra'],
    'correctIndex': 2,
  },
];
final List<Map<String, dynamic>> tvShowQuestions = [
  {
    'question': 'Which Indian TV show features the character Jethalal?',
    'options': ['CID', 'Taarak Mehta Ka Ooltah Chashmah', 'Sarabhai vs Sarabhai', 'Balika Vadhu'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the name of the famous detective TV show on Sony?',
    'options': ['Crime Patrol', 'CID', 'Savdhaan India', 'India’s Most Wanted'],
    'correctIndex': 1,
  },
  {
    'question': 'Which show features the character Sheldon Cooper?',
    'options': ['Friends', 'The Big Bang Theory', 'How I Met Your Mother', 'Modern Family'],
    'correctIndex': 1,
  },
  {
    'question': 'Who is the host of "Kaun Banega Crorepati"?',
    'options': ['Shah Rukh Khan', 'Amitabh Bachchan', 'Salman Khan', 'Anupam Kher'],
    'correctIndex': 1,
  },
  {
    'question': 'Which is NOT a reality TV show?',
    'options': ['Bigg Boss', 'Indian Idol', 'Sacred Games', 'Roadies'],
    'correctIndex': 2,
  },
  {
    'question': 'Which TV series features dragons and the Iron Throne?',
    'options': ['Vikings', 'Game of Thrones', 'Breaking Bad', 'Stranger Things'],
    'correctIndex': 1,
  },
  {
    'question': 'Which show popularized the catchphrase "How you doin’?"?',
    'options': ['Seinfeld', 'Friends', 'The Office', 'Brooklyn Nine-Nine'],
    'correctIndex': 1,
  },
  {
    'question': 'Which animated series features Homer Simpson?',
    'options': ['Family Guy', 'Rick and Morty', 'The Simpsons', 'BoJack Horseman'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the profession of Walter White in "Breaking Bad"?',
    'options': ['Lawyer', 'Cop', 'Chemistry Teacher', 'Engineer'],
    'correctIndex': 2,
  },
  {
    'question': 'Which show is based on a dystopian theme with kids in red suits and masks?',
    'options': ['Money Heist', 'Dark', 'Squid Game', 'The 100'],
    'correctIndex': 2,
  },
];
final List<Map<String, dynamic>> musicQuestions = [
  {
    'question': 'Who is known as the "King of Pop"?',
    'options': ['Elvis Presley', 'Justin Bieber', 'Michael Jackson', 'Prince'],
    'correctIndex': 2,
  },
  {
    'question': 'Which instrument has keys, pedals, and strings?',
    'options': ['Guitar', 'Piano', 'Flute', 'Drums'],
    'correctIndex': 1,
  },
  {
    'question': 'Which singer is famous for the song "Shape of You"?',
    'options': ['Bruno Mars', 'Ed Sheeran', 'Justin Timberlake', 'Shawn Mendes'],
    'correctIndex': 1,
  },
  {
    'question': 'Which Indian playback singer holds the Guinness World Record for most recorded songs?',
    'options': ['Lata Mangeshkar', 'Kishore Kumar', 'Asha Bhosale', 'Arijit Singh'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the highest male singing voice?',
    'options': ['Tenor', 'Bass', 'Alto', 'Soprano'],
    'correctIndex': 0,
  },
  {
    'question': 'Which music genre originated in Jamaica?',
    'options': ['Jazz', 'Reggae', 'Rock', 'Hip-hop'],
    'correctIndex': 1,
  },
  {
    'question': 'Which composer is known for symphonies and went deaf later in life?',
    'options': ['Mozart', 'Beethoven', 'Bach', 'Chopin'],
    'correctIndex': 1,
  },
  {
    'question': 'Which app is primarily used for music streaming?',
    'options': ['YouTube', 'Spotify', 'Instagram', 'Zoom'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the traditional Indian string instrument?',
    'options': ['Tabla', 'Flute', 'Sitar', 'Dhol'],
    'correctIndex': 2,
  },
  {
    'question': 'Which singer is known for “Channa Mereya”?',
    'options': ['Sonu Nigam', 'Arijit Singh', 'KK', 'Shreya Ghoshal'],
    'correctIndex': 1,
  },
];
final List<Map<String, dynamic>> mythologyQuestions = [
  {
    'question': 'Who is the king of gods in Hindu mythology?',
    'options': ['Shiva', 'Brahma', 'Vishnu', 'Indra'],
    'correctIndex': 3,
  },
  {
    'question': 'What is the name of Lord Rama’s wife?',
    'options': ['Sita', 'Radha', 'Draupadi', 'Lakshmi'],
    'correctIndex': 0,
  },
  {
    'question': 'Who wrote the Mahabharata?',
    'options': ['Valmiki', 'Vyasa', 'Tulsidas', 'Kalidasa'],
    'correctIndex': 1,
  },
  {
    'question': 'Which weapon did Lord Vishnu use?',
    'options': ['Trishul', 'Bow', 'Sudarshan Chakra', 'Gada'],
    'correctIndex': 2,
  },
  {
    'question': 'Who is the elephant-headed god in Hinduism?',
    'options': ['Shiva', 'Ganesha', 'Kartikeya', 'Indra'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the name of Arjuna’s bow?',
    'options': ['Pinaka', 'Gandiva', 'Sharanga', 'Vajra'],
    'correctIndex': 1,
  },
  {
    'question': 'Who is the wife of Lord Shiva?',
    'options': ['Radha', 'Parvati', 'Lakshmi', 'Sita'],
    'correctIndex': 1,
  },
  {
    'question': 'Who gave the Bhagavad Gita to Arjuna?',
    'options': ['Bhisma', 'Krishna', 'Drona', 'Yudhishthira'],
    'correctIndex': 1,
  },
  {
    'question': 'Which demon was killed by Goddess Durga?',
    'options': ['Ravana', 'Mahishasura', 'Kumbhakarna', 'Shumbha'],
    'correctIndex': 1,
  },
  {
    'question': 'Who is the god of wealth in Hindu mythology?',
    'options': ['Indra', 'Kuber', 'Varuna', 'Yama'],
    'correctIndex': 1,
  },
];

// Question for For Planets ,
final List<Map<String, dynamic>> earthQuestions = [
  {
    'question': 'What is the shape of the Earth?',
    'options': ['Flat', 'Round', 'Spherical', 'Oval'],
    'correctIndex': 2,
  },
  {
    'question': 'What layer of Earth do we live on?',
    'options': ['Mantle', 'Core', 'Crust', 'Outer Core'],
    'correctIndex': 2,
  },
  {
    'question': 'What percentage of Earth is covered by water?',
    'options': ['50%', '60%', '71%', '80%'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the Earth’s only natural satellite?',
    'options': ['Mars', 'Comet', 'Asteroid', 'Moon'],
    'correctIndex': 3,
  },
  {
    'question': 'Which gas is most abundant in Earth’s atmosphere?',
    'options': ['Oxygen', 'Nitrogen', 'Carbon Dioxide', 'Hydrogen'],
    'correctIndex': 1,
  },
  {
    'question': 'How long does Earth take to rotate once?',
    'options': ['12 hours', '24 hours', '36 hours', '48 hours'],
    'correctIndex': 1,
  },
  {
    'question': 'What causes day and night on Earth?',
    'options': ['Revolution', 'Rotation', 'Sunlight', 'Moonlight'],
    'correctIndex': 1,
  },
  {
    'question': 'What causes seasons on Earth?',
    'options': ['Distance from Sun', 'Earth’s tilt', 'Rotation speed', 'Gravity'],
    'correctIndex': 1,
  },
  {
    'question': 'Which continent is the largest by area?',
    'options': ['Africa', 'Asia', 'North America', 'Europe'],
    'correctIndex': 1,
  },
  {
    'question': 'Which is the deepest ocean on Earth?',
    'options': ['Indian', 'Arctic', 'Atlantic', 'Pacific'],
    'correctIndex': 3,
  },
];
final List<Map<String, dynamic>> sunQuestions = [
  {
    'question': 'What type of star is the Sun?',
    'options': ['Red giant', 'White dwarf', 'Yellow dwarf', 'Neutron star'],
    'correctIndex': 2,
  },
  {
    'question': 'How far is the Sun from the Earth (approximately)?',
    'options': ['93 million miles', '39 million miles', '150 million km', '100 million km'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the primary gas found in the Sun?',
    'options': ['Oxygen', 'Hydrogen', 'Nitrogen', 'Carbon'],
    'correctIndex': 1,
  },
  {
    'question': 'What process produces energy in the Sun?',
    'options': ['Combustion', 'Fission', 'Fusion', 'Radiation'],
    'correctIndex': 2,
  },
  {
    'question': 'Which part of the Sun do we see from Earth?',
    'options': ['Core', 'Radiative Zone', 'Photosphere', 'Corona'],
    'correctIndex': 2,
  },
  {
    'question': 'What are sunspots?',
    'options': ['Hotspots', 'Cold, dark areas', 'Explosions', 'Storms'],
    'correctIndex': 1,
  },
  {
    'question': 'How long does light from the Sun take to reach Earth?',
    'options': ['2 seconds', '8 minutes', '15 minutes', '1 hour'],
    'correctIndex': 1,
  },
  {
    'question': 'Which layer of the Sun is the hottest?',
    'options': ['Core', 'Photosphere', 'Corona', 'Chromosphere'],
    'correctIndex': 0,
  },
  {
    'question': 'What protects Earth from solar wind?',
    'options': ['Ozone layer', 'Atmosphere', 'Magnetic field', 'Clouds'],
    'correctIndex': 2,
  },
  {
    'question': 'What is a solar flare?',
    'options': ['Storm on Earth', 'Wind from Moon', 'Explosion on Sun’s surface', 'Sunlight beam'],
    'correctIndex': 2,
  },
];
final List<Map<String, dynamic>> moonQuestions = [
  {
    'question': 'What is the Moon to Earth?',
    'options': ['A planet', 'A star', 'A natural satellite', 'An asteroid'],
    'correctIndex': 2,
  },
  {
    'question': 'How long does it take the Moon to orbit Earth?',
    'options': ['7 days', '14 days', '27 days', '30 days'],
    'correctIndex': 2,
  },
  {
    'question': 'What causes the phases of the Moon?',
    'options': ['Clouds', 'Earth’s shadow', 'Moon’s shape', 'Sunlight angles'],
    'correctIndex': 3,
  },
  {
    'question': 'Which side of the Moon always faces Earth?',
    'options': ['North', 'South', 'Far side', 'Same side'],
    'correctIndex': 3,
  },
  {
    'question': 'What is a lunar eclipse?',
    'options': ['Moon blocks Sun', 'Earth blocks Moon', 'Sun blocks Earth', 'None of these'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the surface of the Moon mostly covered in?',
    'options': ['Water', 'Ice', 'Dust and rocks', 'Gas'],
    'correctIndex': 2,
  },
  {
    'question': 'Who was the first person to walk on the Moon?',
    'options': ['Neil Armstrong', 'Buzz Aldrin', 'Yuri Gagarin', 'John Glenn'],
    'correctIndex': 0,
  },
  {
    'question': 'When did humans first land on the Moon?',
    'options': ['1965', '1969', '1972', '1975'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the gravitational pull on the Moon compared to Earth?',
    'options': ['Same', '1/2', '1/3', '1/6'],
    'correctIndex': 3,
  },
  {
    'question': 'Why does the Moon shine at night?',
    'options': ['It generates light', 'It reflects sunlight', 'It glows', 'It absorbs light'],
    'correctIndex': 1,
  },
];
final List<Map<String, dynamic>> venusQuestions = [
  {
    'question': 'Which planet is known as Earth’s twin?',
    'options': ['Mars', 'Mercury', 'Venus', 'Neptune'],
    'correctIndex': 2,
  },
  {
    'question': 'Which direction does Venus rotate?',
    'options': ['Clockwise', 'Counter-clockwise', 'No rotation', 'Vertically'],
    'correctIndex': 0,
  },
  {
    'question': 'Why is Venus so hot?',
    'options': ['Proximity to the Sun', 'No atmosphere', 'Strong greenhouse effect', 'It has a molten surface'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the atmosphere of Venus mainly made of?',
    'options': ['Oxygen', 'Carbon Dioxide', 'Hydrogen', 'Nitrogen'],
    'correctIndex': 1,
  },
  {
    'question': 'How many moons does Venus have?',
    'options': ['1', '2', '0', '4'],
    'correctIndex': 2,
  },
  {
    'question': 'Which planet is the brightest object in the night sky after the Moon?',
    'options': ['Jupiter', 'Mars', 'Saturn', 'Venus'],
    'correctIndex': 3,
  },
  {
    'question': 'How long is a day on Venus (rotation)?',
    'options': ['24 hours', '58 days', '243 Earth days', '10 hours'],
    'correctIndex': 2,
  },
  {
    'question': 'Is there water on Venus?',
    'options': ['Yes, in oceans', 'Yes, as vapor', 'Yes, in ice caps', 'No significant water'],
    'correctIndex': 3,
  },
  {
    'question': 'What is the surface pressure like on Venus?',
    'options': ['Similar to Earth', 'Twice Earth’s', '90 times Earth’s', 'Almost zero'],
    'correctIndex': 2,
  },
  {
    'question': 'Who was the first to send a probe to Venus?',
    'options': ['USA', 'Japan', 'India', 'Soviet Union'],
    'correctIndex': 3,
  },
];
final List<Map<String, dynamic>> mercuryQuestions = [
  {
    'question': 'Which planet is closest to the Sun?',
    'options': ['Venus', 'Earth', 'Mars', 'Mercury'],
    'correctIndex': 3,
  },
  {
    'question': 'Does Mercury have any moons?',
    'options': ['Yes, 1', 'Yes, 2', 'No', 'Yes, many'],
    'correctIndex': 2,
  },
  {
    'question': 'How long does Mercury take to orbit the Sun?',
    'options': ['365 days', '88 days', '180 days', '120 days'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the surface of Mercury like?',
    'options': ['Covered in ice', 'Volcanic', 'Rocky with craters', 'Gaseous'],
    'correctIndex': 2,
  },
  {
    'question': 'Which planet has the most extreme temperature difference?',
    'options': ['Mars', 'Earth', 'Mercury', 'Venus'],
    'correctIndex': 2,
  },
  {
    'question': 'Why is Mercury hard to observe from Earth?',
    'options': ['Too far', 'Too small', 'Close to Sun’s glare', 'It’s invisible'],
    'correctIndex': 2,
  },
  {
    'question': 'What is Mercury’s atmosphere like?',
    'options': ['Thick and hot', 'Cold and dense', 'Almost none', 'Rich in oxygen'],
    'correctIndex': 2,
  },
  {
    'question': 'Which spacecraft first visited Mercury?',
    'options': ['Voyager 1', 'Mariner 10', 'Pioneer', 'New Horizons'],
    'correctIndex': 1,
  },
  {
    'question': 'What is Mercury mainly made of?',
    'options': ['Ice and gas', 'Rock and metal', 'Sand and dust', 'Lava'],
    'correctIndex': 1,
  },
  {
    'question': 'How long is a day on Mercury (in Earth time)?',
    'options': ['24 hours', '88 days', '59 Earth days', '365 days'],
    'correctIndex': 2,
  },
];
final List<Map<String, dynamic>> jupiterQuestions = [
  {
    'question': 'Which is the largest planet in our solar system?',
    'options': ['Saturn', 'Jupiter', 'Neptune', 'Earth'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the Great Red Spot on Jupiter?',
    'options': ['A volcano', 'A giant storm', 'A crater', 'A moon'],
    'correctIndex': 1,
  },
  {
    'question': 'What is Jupiter mostly made of?',
    'options': ['Rock', 'Water', 'Gas', 'Ice'],
    'correctIndex': 2,
  },
  {
    'question': 'How many moons does Jupiter have (over)?',
    'options': ['1', '10', '27', 'More than 70'],
    'correctIndex': 3,
  },
  {
    'question': 'Which spacecraft famously studied Jupiter?',
    'options': ['Voyager', 'Hubble', 'Cassini', 'Mars Rover'],
    'correctIndex': 0,
  },
  {
    'question': 'What are Jupiter’s rings made of?',
    'options': ['Ice', 'Dust particles', 'Gas', 'Rock'],
    'correctIndex': 1,
  },
  {
    'question': 'Which is the largest moon of Jupiter?',
    'options': ['Europa', 'Ganymede', 'Io', 'Callisto'],
    'correctIndex': 1,
  },
  {
    'question': 'What type of planet is Jupiter?',
    'options': ['Terrestrial', 'Dwarf', 'Gas giant', 'Ice giant'],
    'correctIndex': 2,
  },
  {
    'question': 'Does Jupiter have a solid surface?',
    'options': ['Yes', 'No', 'Only partially', 'It’s unknown'],
    'correctIndex': 1,
  },
  {
    'question': 'How long is one day on Jupiter?',
    'options': ['24 hours', '10 hours', '18 hours', '12 hours'],
    'correctIndex': 1,
  },
];
final List<Map<String, dynamic>> saturnQuestions = [
  {
    'question': 'What is Saturn most famous for?',
    'options': ['Rings', 'Storms', 'Moons', 'Atmosphere'],
    'correctIndex': 0,
  },
  {
    'question': 'Which planet is known as the "Ringed Planet"?',
    'options': ['Jupiter', 'Neptune', 'Saturn', 'Uranus'],
    'correctIndex': 2,
  },
  {
    'question': 'What is Saturn mainly composed of?',
    'options': ['Rock and water', 'Gas and ice', 'Metal and gas', 'Hydrogen and helium'],
    'correctIndex': 3,
  },
  {
    'question': 'How many moons does Saturn have?',
    'options': ['27', '62', '82', '95'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the largest moon of Saturn?',
    'options': ['Titan', 'Enceladus', 'Mimas', 'Rhea'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the main material of Saturn’s rings?',
    'options': ['Ice', 'Rock', 'Dust', 'Gases'],
    'correctIndex': 0,
  },
  {
    'question': 'How long is one day on Saturn?',
    'options': ['24 hours', '10 hours', '12 hours', '16 hours'],
    'correctIndex': 1,
  },
  {
    'question': 'Which spacecraft visited Saturn?',
    'options': ['Voyager', 'Cassini', 'Pioneer', 'Hubble'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the atmospheric composition of Saturn?',
    'options': ['Mostly nitrogen', 'Mostly oxygen', 'Mostly hydrogen and helium', 'Mostly carbon dioxide'],
    'correctIndex': 2,
  },
  {
    'question': 'Is Saturn a gas giant?',
    'options': ['Yes', 'No', 'Partially', 'Only in some areas'],
    'correctIndex': 0,
  },
];
final List<Map<String, dynamic>> uranusQuestions = [
  {
    'question': 'Which planet is known for rotating on its side?',
    'options': ['Venus', 'Mars', 'Uranus', 'Jupiter'],
    'correctIndex': 2,
  },
  {
    'question': 'What is Uranus primarily composed of?',
    'options': ['Rock and metal', 'Ice and gas', 'Hydrogen and oxygen', 'Methane and carbon dioxide'],
    'correctIndex': 1,
  },
  {
    'question': 'How many moons does Uranus have?',
    'options': ['10', '27', '15', '13'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the color of Uranus?',
    'options': ['Green', 'Blue', 'Yellow', 'Brown'],
    'correctIndex': 1,
  },
  {
    'question': 'Which spacecraft first visited Uranus?',
    'options': ['Voyager 1', 'Pioneer 10', 'Voyager 2', 'Hubble'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the main component of Uranus’s atmosphere?',
    'options': ['Methane', 'Carbon dioxide', 'Nitrogen', 'Oxygen'],
    'correctIndex': 0,
  },
  {
    'question': 'How long does it take Uranus to orbit the Sun?',
    'options': ['12 Earth years', '50 Earth years', '84 Earth years', '120 Earth years'],
    'correctIndex': 2,
  },
  {
    'question': 'What type of planet is Uranus?',
    'options': ['Gas giant', 'Terrestrial', 'Ice giant', 'Dwarf planet'],
    'correctIndex': 2,
  },
  {
    'question': 'What is unique about Uranus’s rotation?',
    'options': ['It rotates slowly', 'It rotates on its side', 'It rotates in reverse', 'It doesn’t rotate'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the surface temperature of Uranus?',
    'options': ['-200°C', '-224°C', '-100°C', '0°C'],
    'correctIndex': 1,
  },
];
final List<Map<String, dynamic>> neptuneQuestions = [
  {
    'question': 'Which planet is known as the "Windiest Planet"?',
    'options': ['Uranus', 'Saturn', 'Neptune', 'Jupiter'],
    'correctIndex': 2,
  },
  {
    'question': 'What is Neptune primarily composed of?',
    'options': ['Rock and ice', 'Gas and hydrogen', 'Ice and gases', 'Hydrogen and oxygen'],
    'correctIndex': 2,
  },
  {
    'question': 'How many moons does Neptune have?',
    'options': ['8', '14', '16', '13'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the name of Neptune’s largest moon?',
    'options': ['Triton', 'Proteus', 'Nereid', 'Charon'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the color of Neptune?',
    'options': ['Green', 'Blue', 'Yellow', 'Red'],
    'correctIndex': 1,
  },
  {
    'question': 'Which spacecraft visited Neptune?',
    'options': ['Voyager 2', 'Hubble', 'Cassini', 'Pioneer 10'],
    'correctIndex': 0,
  },
  {
    'question': 'What is Neptune’s atmosphere mostly composed of?',
    'options': ['Methane', 'Hydrogen', 'Helium', 'Nitrogen'],
    'correctIndex': 0,
  },
  {
    'question': 'How long is a year on Neptune?',
    'options': ['50 Earth years', '84 Earth years', '165 Earth years', '200 Earth years'],
    'correctIndex': 2,
  },
  {
    'question': 'Does Neptune have rings?',
    'options': ['Yes', 'No', 'Partially', 'Only when observed'],
    'correctIndex': 0,
  },
  {
    'question': 'What causes the strong winds on Neptune?',
    'options': ['Gravitational pull', 'Heat from the Sun', 'Internal heat and atmospheric pressure', 'Magnetic field'],
    'correctIndex': 2,
  },
];
final List<Map<String, dynamic>> marsQuestions = [
  {
    'question': 'Which planet is known as the "Red Planet"?',
    'options': ['Jupiter', 'Mars', 'Venus', 'Saturn'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the main component of Mars’s atmosphere?',
    'options': ['Oxygen', 'Carbon Dioxide', 'Nitrogen', 'Methane'],
    'correctIndex': 1,
  },
  {
    'question': 'How many moons does Mars have?',
    'options': ['0', '1', '2', '4'],
    'correctIndex': 2,
  },
  {
    'question': 'What are the names of Mars’s two moons?',
    'options': ['Phobos and Deimos', 'Titan and Europa', 'Io and Callisto', 'Enceladus and Mimas'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the largest volcano on Mars?',
    'options': ['Olympus Mons', 'Mount Everest', 'Mount Olympus', 'Vesuvius'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the average surface temperature on Mars?',
    'options': ['-50°C', '5°C', '-63°C', '15°C'],
    'correctIndex': 2,
  },
  {
    'question': 'Which rover first landed on Mars in 1997?',
    'options': ['Curiosity', 'Opportunity', 'Perseverance', 'Spirit'],
    'correctIndex': 3,
  },
  {
    'question': 'What is the main cause of Mars’s reddish color?',
    'options': ['Iron oxide (rust)', 'Water', 'Dust storms', 'Volcanic ash'],
    'correctIndex': 0,
  },
  {
    'question': 'Does Mars have an atmosphere?',
    'options': ['Yes, thick atmosphere', 'Yes, but very thin', 'No, it’s a vacuum', 'Yes, with toxic gases'],
    'correctIndex': 1,
  },
  {
    'question': 'How long does it take Mars to orbit the Sun?',
    'options': ['365 days', '687 days', '1,000 days', '780 days'],
    'correctIndex': 1,
  },
];
final List<Map<String, dynamic>> plutoQuestions = [
  {
    'question': 'What is Pluto classified as?',
    'options': ['Planet', 'Dwarf planet', 'Comet', 'Asteroid'],
    'correctIndex': 1,
  },
  {
    'question': 'Who discovered Pluto?',
    'options': ['Albert Einstein', 'Clyde Tombaugh', 'Galileo Galilei', 'Isaac Newton'],
    'correctIndex': 1,
  },
  {
    'question': 'What year was Pluto discovered?',
    'options': ['1910', '1929', '1930', '1945'],
    'correctIndex': 2,
  },
  {
    'question': 'Which is Pluto’s largest moon?',
    'options': ['Charon', 'Europa', 'Titan', 'Triton'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the primary component of Pluto’s atmosphere?',
    'options': ['Methane', 'Carbon dioxide', 'Nitrogen', 'Oxygen'],
    'correctIndex': 0,
  },
  {
    'question': 'How long does it take Pluto to orbit the Sun?',
    'options': ['200 years', '248 years', '150 years', '1,000 years'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the diameter of Pluto?',
    'options': ['1,200 km', '3,000 km', '2,377 km', '5,000 km'],
    'correctIndex': 2,
  },
  {
    'question': 'Pluto was reclassified as a dwarf planet in what year?',
    'options': ['2006', '1998', '2010', '2000'],
    'correctIndex': 0,
  },
  {
    'question': 'Which spacecraft visited Pluto?',
    'options': ['Voyager 1', 'New Horizons', 'Cassini', 'Pioneer 10'],
    'correctIndex': 1,
  },
  {
    'question': 'How far is Pluto from the Sun?',
    'options': ['5.9 billion km', '6.5 billion km', '7.4 billion km', '4.8 billion km'],
    'correctIndex': 0,
  },
];







// Question for For Inviroment,
final List<Map<String, dynamic>> humanQuestions = [
  {
    'question': 'What is the average lifespan of a human?',
    'options': ['50-60 years', '70-80 years', '60-70 years', '100-110 years'],
    'correctIndex': 1,
  },
  {
    'question': 'How many bones are in the adult human body?',
    'options': ['206', '215', '198', '240'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the largest organ in the human body?',
    'options': ['Heart', 'Brain', 'Liver', 'Skin'],
    'correctIndex': 3,
  },
  {
    'question': 'Which system is responsible for transporting oxygen and nutrients in the human body?',
    'options': ['Nervous system', 'Digestive system', 'Circulatory system', 'Endocrine system'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the human brain’s average weight?',
    'options': ['1 kg', '1.5 kg', '2.2 kg', '2.5 kg'],
    'correctIndex': 1,
  },
  {
    'question': 'Which is the largest human organ?',
    'options': ['Brain', 'Liver', 'Skin', 'Lungs'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the smallest bone in the human body?',
    'options': ['Stapes', 'Femur', 'Tibia', 'Ulna'],
    'correctIndex': 0,
  },
  {
    'question': 'What part of the body does the heart pump blood to?',
    'options': ['Brain', 'Lungs', 'Kidneys', 'All of the above'],
    'correctIndex': 3,
  },
  {
    'question': 'What is the average body temperature of a human?',
    'options': ['36°C', '37°C', '38°C', '39°C'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the study of human genes called?',
    'options': ['Genetics', 'Anthropology', 'Psychology', 'Physiology'],
    'correctIndex': 0,
  },
];
final List<Map<String, dynamic>> animalsQuestions = [
  {
    'question': 'Which animal is known as the "King of the Jungle"?',
    'options': ['Elephant', 'Tiger', 'Lion', 'Bear'],
    'correctIndex': 2,
  },
  {
    'question': 'Which mammal is known to lay eggs?',
    'options': ['Kangaroo', 'Platypus', 'Whale', 'Bat'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the largest animal on Earth?',
    'options': ['Blue whale', 'African elephant', 'Shark', 'Giraffe'],
    'correctIndex': 0,
  },
  {
    'question': 'Which animal is known to have the longest lifespan?',
    'options': ['Human', 'Tortoise', 'Whale', 'Elephant'],
    'correctIndex': 1,
  },
  {
    'question': 'Which animal can live without water for weeks?',
    'options': ['Camel', 'Lion', 'Elephant', 'Zebra'],
    'correctIndex': 0,
  },
  {
    'question': 'Which animal is known for its ability to change colors?',
    'options': ['Chameleon', 'Cuttlefish', 'Octopus', 'Alligator'],
    'correctIndex': 0,
  },
  {
    'question': 'Which bird is known for its beautiful tail feathers?',
    'options': ['Peacock', 'Eagle', 'Sparrow', 'Owl'],
    'correctIndex': 0,
  },
  {
    'question': 'Which animal has the fastest land speed?',
    'options': ['Cheetah', 'Lion', 'Horse', 'Elephant'],
    'correctIndex': 0,
  },
  {
    'question': 'Which is the only mammal capable of true flight?',
    'options': ['Bat', 'Bird', 'Flying squirrel', 'Insect'],
    'correctIndex': 0,
  },
  {
    'question': 'Which animal is famous for its long neck?',
    'options': ['Elephant', 'Giraffe', 'Kangaroo', 'Zebra'],
    'correctIndex': 1,
  },
];
final List<Map<String, dynamic>> birdsQuestions = [
  {
    'question': 'Which bird is known for its ability to mimic human speech?',
    'options': ['Parrot', 'Crow', 'Sparrow', 'Owl'],
    'correctIndex': 0,
  },
  {
    'question': 'Which bird migrates the furthest distance?',
    'options': ['Swan', 'Arctic Tern', 'Pigeon', 'Eagle'],
    'correctIndex': 1,
  },
  {
    'question': 'Which bird is known for building nests out of twigs and branches?',
    'options': ['Eagle', 'Pigeon', 'Penguin', 'Woodpecker'],
    'correctIndex': 1,
  },
  {
    'question': 'Which bird has the largest wingspan?',
    'options': ['Albatross', 'Ostrich', 'Eagle', 'Condor'],
    'correctIndex': 0,
  },
  {
    'question': 'What type of bird is a "Kingfisher"?',
    'options': ['Water bird', 'Land bird', 'Carnivorous bird', 'Scavenger bird'],
    'correctIndex': 0,
  },
  {
    'question': 'Which bird is a symbol of peace?',
    'options': ['Eagle', 'Dove', 'Crow', 'Owl'],
    'correctIndex': 1,
  },
  {
    'question': 'Which bird is known for its colorful plumage?',
    'options': ['Parrot', 'Peacock', 'Hummingbird', 'All of the above'],
    'correctIndex': 3,
  },
  {
    'question': 'What bird is known for its migratory nature, traveling thousands of miles?',
    'options': ['Penguin', 'Ostrich', 'Arctic Tern', 'Robin'],
    'correctIndex': 2,
  },
  {
    'question': 'Which bird cannot fly?',
    'options': ['Ostrich', 'Eagle', 'Penguin', 'Both Ostrich and Penguin'],
    'correctIndex': 3,
  },
  {
    'question': 'What bird is commonly associated with delivering babies in myths?',
    'options': ['Eagle', 'Stork', 'Penguin', 'Dove'],
    'correctIndex': 1,
  },
];
final List<Map<String, dynamic>> natureQuestions = [
  {
    'question': 'What is the process by which plants make their own food?',
    'options': ['Respiration', 'Photosynthesis', 'Digestion', 'Evaporation'],
    'correctIndex': 1,
  },
  {
    'question': 'Which natural disaster is caused by the movement of tectonic plates?',
    'options': ['Earthquake', 'Tornado', 'Flood', 'Drought'],
    'correctIndex': 0,
  },
  {
    'question': 'Which natural resource is renewable?',
    'options': ['Oil', 'Coal', 'Sunlight', 'Natural gas'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the largest living organism on Earth?',
    'options': ['Blue whale', 'Great Barrier Reef', 'Giant Sequoia', 'Honey fungus'],
    'correctIndex': 3,
  },
  {
    'question': 'Which gas is essential for life on Earth?',
    'options': ['Carbon dioxide', 'Oxygen', 'Nitrogen', 'Hydrogen'],
    'correctIndex': 1,
  },
  {
    'question': 'Which is the largest desert on Earth?',
    'options': ['Sahara Desert', 'Gobi Desert', 'Arctic Desert', 'Atacama Desert'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the tallest mountain on Earth?',
    'options': ['Mount Kilimanjaro', 'Mount Everest', 'K2', 'Mount Fuji'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the term for the natural home of an animal?',
    'options': ['Nest', 'Cave', 'Habitat', 'Den'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the largest rainforest in the world?',
    'options': ['Amazon Rainforest', 'Congo Rainforest', 'Southeast Asian Rainforest', 'Daintree Rainforest'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the primary source of energy for most ecosystems?',
    'options': ['Wind', 'Water', 'Sunlight', 'Heat from the Earth'],
    'correctIndex': 2,
  },
];
final List<Map<String, dynamic>> treeQuestions = [
  {
    'question': 'What is the tallest tree species in the world?',
    'options': ['Redwood', 'Oak', 'Pine', 'Maple'],
    'correctIndex': 0,
  },
  {
    'question': 'Which part of the tree produces oxygen?',
    'options': ['Roots', 'Leaves', 'Bark', 'Branches'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the process called by which trees make their food?',
    'options': ['Absorption', 'Photosynthesis', 'Transpiration', 'Respiration'],
    'correctIndex': 1,
  },
  {
    'question': 'What type of trees lose their leaves in autumn?',
    'options': ['Evergreen', 'Deciduous', 'Coniferous', 'Tropical'],
    'correctIndex': 1,
  },
  {
    'question': 'Which tree is known for its syrup?',
    'options': ['Maple', 'Oak', 'Pine', 'Birch'],
    'correctIndex': 0,
  },
  {
    'question': 'Which tree produces acorns?',
    'options': ['Maple', 'Pine', 'Oak', 'Birch'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the oldest known tree species?',
    'options': ['Sequoia', 'Ginkgo', 'Pine', 'Cypress'],
    'correctIndex': 1,
  },
  {
    'question': 'Which tree is famous for its red bark?',
    'options': ['Redwood', 'Maple', 'Cherry', 'Elm'],
    'correctIndex': 0,
  },
  {
    'question': 'What type of tree is an oak?',
    'options': ['Deciduous', 'Coniferous', 'Evergreen', 'Tropical'],
    'correctIndex': 0,
  },
  {
    'question': 'Which tree produces the largest seeds?',
    'options': ['Coconut', 'Maple', 'Pine', 'Redwood'],
    'correctIndex': 0,
  },
];
final List<Map<String, dynamic>> riverQuestions = [
  {
    'question': 'Which is the longest river in the world?',
    'options': ['Amazon River', 'Nile River', 'Yangtze River', 'Mississippi River'],
    'correctIndex': 1,
  },
  {
    'question': 'Which river is the longest in India?',
    'options': ['Ganges', 'Yamuna', 'Godavari', 'Brahmaputra'],
    'correctIndex': 0,
  },
  {
    'question': 'Which river flows through the Grand Canyon?',
    'options': ['Colorado River', 'Mississippi River', 'Amazon River', 'Yangtze River'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the major river that flows through Egypt?',
    'options': ['Amazon River', 'Nile River', 'Ganges River', 'Yangtze River'],
    'correctIndex': 1,
  },
  {
    'question': 'Which river is known as the "Mother of Rivers" in South America?',
    'options': ['Amazon River', 'Orinoco River', 'Mekong River', 'Parana River'],
    'correctIndex': 0,
  },
  {
    'question': 'Which river is considered the longest river in Asia?',
    'options': ['Yangtze River', 'Mekong River', 'Ganges River', 'Yellow River'],
    'correctIndex': 0,
  },
  {
    'question': 'Which river is the longest in Europe?',
    'options': ['Volga River', 'Danube River', 'Thames River', 'Rhine River'],
    'correctIndex': 0,
  },
  {
    'question': 'Which river is the primary source of water for the city of New York?',
    'options': ['Hudson River', 'Missouri River', 'Colorado River', 'Ohio River'],
    'correctIndex': 0,
  },
  {
    'question': 'Which river is known for flowing through the desert of Egypt?',
    'options': ['Nile River', 'Amazon River', 'Yellow River', 'Colorado River'],
    'correctIndex': 0,
  },
  {
    'question': 'Which river is the primary water source for the city of London?',
    'options': ['Thames River', 'Seine River', 'Danube River', 'Rhine River'],
    'correctIndex': 0,
  },
];
final List<Map<String, dynamic>> forestQuestions = [
  {
    'question': 'What is a forest?',
    'options': ['A desert with little rain', 'An area with dense trees and wildlife', 'A large mountain', 'A place with only water bodies'],
    'correctIndex': 1,
  },
  {
    'question': 'Which of the following is a type of forest?',
    'options': ['Tropical Rainforest', 'Sandy Desert', 'Coral Reef', 'Glacier'],
    'correctIndex': 0,
  },
  {
    'question': 'Which gas is produced in abundance by forests?',
    'options': ['Carbon dioxide', 'Oxygen', 'Nitrogen', 'Hydrogen'],
    'correctIndex': 1,
  },
  {
    'question': 'Which animal is commonly found in forests?',
    'options': ['Lion', 'Camel', 'Penguin', 'Shark'],
    'correctIndex': 0,
  },
  {
    'question': 'What is deforestation?',
    'options': ['Planting more trees', 'Cutting down trees', 'Saving animals', 'Creating national parks'],
    'correctIndex': 1,
  },
  {
    'question': 'Which forest is the largest in the world?',
    'options': ['Amazon Rainforest', 'Sundarbans', 'Congo Basin', 'Black Forest'],
    'correctIndex': 0,
  },
  {
    'question': 'Forests help in maintaining the balance of which cycle?',
    'options': ['Nitrogen cycle', 'Carbon cycle', 'Water cycle', 'Oxygen cycle'],
    'correctIndex': 2,
  },
  {
    'question': 'Which of the following is a benefit of forests?',
    'options': ['Air pollution', 'Soil erosion', 'Clean air and climate control', 'Desert formation'],
    'correctIndex': 2,
  },
  {
    'question': 'Which tree is commonly found in coniferous forests?',
    'options': ['Pine', 'Neem', 'Banyan', 'Coconut'],
    'correctIndex': 0,
  },
  {
    'question': 'What is afforestation?',
    'options': ['Cutting trees', 'Planting trees', 'Burning forests', 'Building roads'],
    'correctIndex': 1,
  },
];


// Question for For Sports Games,
final List<Map<String, dynamic>> cricketQuestions = [
  {
    'question': 'Which country won the first Cricket World Cup?',
    'options': ['Australia', 'India', 'West Indies', 'England'],
    'correctIndex': 2,
  },
  {
    'question': 'Who is known as the "Master Blaster" of cricket?',
    'options': ['Virat Kohli', 'Shane Warne', 'Sachin Tendulkar', 'Brian Lara'],
    'correctIndex': 2,
  },
  {
    'question': 'How many players are there on a cricket team?',
    'options': ['11', '9', '10', '12'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the highest score ever made in a single cricket match?',
    'options': ['200', '300', '400', '500'],
    'correctIndex': 2,
  },
  {
    'question': 'Which country invented cricket?',
    'options': ['India', 'Australia', 'England', 'South Africa'],
    'correctIndex': 2,
  },
  {
    'question': 'Which cricket player holds the record for the most wickets in Test cricket?',
    'options': ['Shane Warne', 'Muttiah Muralitharan', 'Anil Kumble', 'James Anderson'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the name of the famous cricket ground in India?',
    'options': ['Eden Gardens', 'Lord’s', 'Melbourne Cricket Ground', 'Wankhede Stadium'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the maximum number of overs in a standard One Day International (ODI) cricket match?',
    'options': ['20', '40', '50', '60'],
    'correctIndex': 2,
  },
  {
    'question': 'Who is known as the "King of Cricket"?',
    'options': ['Virat Kohli', 'Sachin Tendulkar', 'Jacques Kallis', 'Ricky Ponting'],
    'correctIndex': 1,
  },
  {
    'question': 'Which team won the ICC T20 World Cup in 2007?',
    'options': ['India', 'Pakistan', 'Sri Lanka', 'Australia'],
    'correctIndex': 0,
  },
];
final List<Map<String, dynamic>> footballQuestions = [
  {
    'question': 'Which country won the FIFA World Cup in 2018?',
    'options': ['Germany', 'Brazil', 'France', 'Argentina'],
    'correctIndex': 2,
  },
  {
    'question': 'Who is known as the "King of Football"?',
    'options': ['Cristiano Ronaldo', 'Lionel Messi', 'Pelé', 'Diego Maradona'],
    'correctIndex': 2,
  },
  {
    'question': 'How many players are there on a football team?',
    'options': ['11', '12', '10', '9'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the maximum number of players a football team can have on the field during a match?',
    'options': ['10', '12', '11', '9'],
    'correctIndex': 2,
  },
  {
    'question': 'Which country has won the most FIFA World Cups?',
    'options': ['Germany', 'Brazil', 'Argentina', 'Italy'],
    'correctIndex': 1,
  },
  {
    'question': 'Who won the Ballon d\'Or in 2020?',
    'options': ['Cristiano Ronaldo', 'Lionel Messi', 'Robert Lewandowski', 'Virgil van Dijk'],
    'correctIndex': 1,
  },
  {
    'question': 'Which club does Lionel Messi play for?',
    'options': ['Barcelona', 'Manchester United', 'Paris Saint-Germain', 'Juventus'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the length of a standard football pitch?',
    'options': ['100-110 meters', '90-100 meters', '110-120 meters', '80-90 meters'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the maximum number of substitutions allowed in a football match?',
    'options': ['3', '5', '7', '6'],
    'correctIndex': 1,
  },
  {
    'question': 'Who is the all-time top scorer in the history of the FIFA World Cup?',
    'options': ['Pelé', 'Cristiano Ronaldo', 'Marta', 'Miroslav Klose'],
    'correctIndex': 3,
  },
];
final List<Map<String, dynamic>> hockeyQuestions = [
  {
    'question': 'Which country won the 2018 Hockey World Cup?',
    'options': ['India', 'Australia', 'Germany', 'Netherlands'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the size of a standard hockey field?',
    'options': ['100m x 50m', '100m x 60m', '120m x 60m', '130m x 70m'],
    'correctIndex': 2,
  },
  {
    'question': 'How many players are there in a hockey team?',
    'options': ['10', '11', '12', '7'],
    'correctIndex': 1,
  },
  {
    'question': 'Which country invented field hockey?',
    'options': ['England', 'India', 'Australia', 'Germany'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the name of the famous annual field hockey tournament in India?',
    'options': ['Hockey World League', 'Pro Hockey League', 'Champions Trophy', 'Indian Hockey League'],
    'correctIndex': 3,
  },
  {
    'question': 'Which country has won the most Olympic gold medals in field hockey?',
    'options': ['India', 'Pakistan', 'Germany', 'Australia'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the standard number of periods in a field hockey match?',
    'options': ['2', '3', '4', '5'],
    'correctIndex': 2,
  },
  {
    'question': 'In which year did India win its first Olympic gold medal in hockey?',
    'options': ['1928', '1932', '1936', '1948'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the name of the major tournament for men’s field hockey?',
    'options': ['World Hockey Cup', 'Hockey World League', 'Champions Trophy', 'Pro Hockey League'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the maximum time allowed to take a penalty corner in field hockey?',
    'options': ['10 seconds', '15 seconds', '20 seconds', '30 seconds'],
    'correctIndex': 1,
  },
];
final List<Map<String, dynamic>> baseballQuestions = [
  {
    'question': 'Which team has won the most World Series titles?',
    'options': ['New York Yankees', 'Boston Red Sox', 'Chicago Cubs', 'Los Angeles Dodgers'],
    'correctIndex': 0,
  },
  {
    'question': 'Who holds the record for the most home runs in a single season?',
    'options': ['Babe Ruth', 'Barry Bonds', 'Hank Aaron', 'Mark McGwire'],
    'correctIndex': 1,
  },
  {
    'question': 'How many players are on a baseball team?',
    'options': ['8', '9', '10', '11'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the distance between the bases in a Major League Baseball field?',
    'options': ['80 feet', '90 feet', '100 feet', '110 feet'],
    'correctIndex': 1,
  },
  {
    'question': 'Who is known as the "Sultan of Swat"?',
    'options': ['Babe Ruth', 'Joe DiMaggio', 'Ted Williams', 'Lou Gehrig'],
    'correctIndex': 0,
  },
  {
    'question': 'Which player is known for his "The Catch" in the 1954 World Series?',
    'options': ['Willie Mays', 'Joe DiMaggio', 'Hank Aaron', 'Mickey Mantle'],
    'correctIndex': 0,
  },
  {
    'question': 'Which pitch is thrown the fastest in baseball?',
    'options': ['Fastball', 'Curveball', 'Slider', 'Changeup'],
    'correctIndex': 0,
  },
  {
    'question': 'In which country was baseball first played?',
    'options': ['United States', 'Japan', 'Cuba', 'Dominican Republic'],
    'correctIndex': 0,
  },
  {
    'question': 'How many innings are in a standard Major League Baseball game?',
    'options': ['7', '8', '9', '10'],
    'correctIndex': 2,
  },
  {
    'question': 'Which position does the player who stands behind home plate play?',
    'options': ['Pitcher', 'Catcher', 'Shortstop', 'First Baseman'],
    'correctIndex': 1,
  },
];
final List<Map<String, dynamic>> tennisQuestions = [
  {
    'question': 'Who holds the record for the most Grand Slam singles titles?',
    'options': ['Roger Federer', 'Rafael Nadal', 'Serena Williams', 'Novak Djokovic'],
    'correctIndex': 1,
  },
  {
    'question': 'How many points are required to win a game in tennis?',
    'options': ['3', '4', '5', '6'],
    'correctIndex': 1,
  },
  {
    'question': 'In tennis, what is a score of 40-40 called?',
    'options': ['Deuce', 'Advantage', 'Match Point', 'Break Point'],
    'correctIndex': 0,
  },
  {
    'question': 'Which surface is used for the French Open?',
    'options': ['Grass', 'Clay', 'Hardcourt', 'Carpet'],
    'correctIndex': 1,
  },
  {
    'question': 'Who was the first female tennis player to win 23 Grand Slam singles titles?',
    'options': ['Martina Navratilova', 'Venus Williams', 'Serena Williams', 'Steffi Graf'],
    'correctIndex': 2,
  },
  {
    'question': 'Which country has the most Wimbledon titles?',
    'options': ['United States', 'United Kingdom', 'Australia', 'Switzerland'],
    'correctIndex': 0,
  },
  {
    'question': 'How many sets are played in a standard men’s tennis match?',
    'options': ['1', '3', '5', '7'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the name of the tournament played on the green grass courts of London?',
    'options': ['French Open', 'Australian Open', 'US Open', 'Wimbledon'],
    'correctIndex': 3,
  },
  {
    'question': 'Which tennis player has the most ATP Masters 1000 titles?',
    'options': ['Roger Federer', 'Rafael Nadal', 'Novak Djokovic', 'Andy Murray'],
    'correctIndex': 2,
  },
  {
    'question': 'Which tennis player is known as "The King of Clay"?',
    'options': ['Rafael Nadal', 'Roger Federer', 'Novak Djokovic', 'Andy Murray'],
    'correctIndex': 0,
  },
];
final List<Map<String, dynamic>> volleyballQuestions = [
  {
    'question': 'How many players are there in a volleyball team?',
    'options': ['5', '6', '7', '8'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the maximum number of touches a team can make before sending the ball over the net?',
    'options': ['2', '3', '4', '5'],
    'correctIndex': 1,
  },
  {
    'question': 'In which country did volleyball originate?',
    'options': ['Brazil', 'United States', 'Italy', 'France'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the term for when the ball touches the floor inside the court?',
    'options': ['Serve', 'Block', 'Spike', 'Kill'],
    'correctIndex': 3,
  },
  {
    'question': 'What is the net height in women’s volleyball?',
    'options': ['2.24 meters', '2.43 meters', '2.50 meters', '2.75 meters'],
    'correctIndex': 0,
  },
  {
    'question': 'Which player position is responsible for setting the ball for attackers?',
    'options': ['Libero', 'Outside hitter', 'Setter', 'Defensive specialist'],
    'correctIndex': 2,
  },
  {
    'question': 'How many sets are played in a standard volleyball match?',
    'options': ['3', '4', '5', '6'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the maximum number of players allowed to rotate in a volleyball team?',
    'options': ['5', '6', '7', '8'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the term for a defensive action where a player attempts to intercept the ball at the net?',
    'options': ['Dink', 'Block', 'Dig', 'Serve'],
    'correctIndex': 1,
  },
  {
    'question': 'Which team won the Olympic gold medal in men’s volleyball in 2020?',
    'options': ['Russia', 'Brazil', 'United States', 'France'],
    'correctIndex': 3,
  },
];
final List<Map<String, dynamic>> basketballQuestions = [
  {
    'question': 'Who holds the record for the most points scored in a single NBA game?',
    'options': ['Michael Jordan', 'Kareem Abdul-Jabbar', 'Wilt Chamberlain', 'LeBron James'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the standard height of a basketball hoop?',
    'options': ['9 feet', '10 feet', '11 feet', '12 feet'],
    'correctIndex': 1,
  },
  {
    'question': 'Which player is known as "The King" in basketball?',
    'options': ['Michael Jordan', 'Kobe Bryant', 'LeBron James', 'Stephen Curry'],
    'correctIndex': 2,
  },
  {
    'question': 'Which team won the most NBA Championships in the 1990s?',
    'options': ['Los Angeles Lakers', 'Chicago Bulls', 'Boston Celtics', 'Miami Heat'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the name of the NBA championship trophy?',
    'options': ['Larry O’Brien Trophy', 'Bill Russell Trophy', 'Kareem Abdul-Jabbar Trophy', 'Michael Jordan Trophy'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the term for when a player takes too many steps without dribbling the basketball?',
    'options': ['Double Dribble', 'Traveling', 'Foul', 'Violation'],
    'correctIndex': 1,
  },
  {
    'question': 'How many players are there on a basketball team?',
    'options': ['5', '6', '7', '8'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the length of a standard NBA basketball game?',
    'options': ['36 minutes', '48 minutes', '60 minutes', '72 minutes'],
    'correctIndex': 1,
  },
  {
    'question': 'Which player is known for his "Sky Hook" shot?',
    'options': ['LeBron James', 'Michael Jordan', 'Kareem Abdul-Jabbar', 'Stephen Curry'],
    'correctIndex': 2,
  },
  {
    'question': 'Which team won the NBA Championship in 2020?',
    'options': ['Los Angeles Lakers', 'Miami Heat', 'Toronto Raptors', 'Golden State Warriors'],
    'correctIndex': 0,
  },
];
final List<Map<String, dynamic>> chessQuestions = [
  {
    'question': 'Who is known as the "Father of Chess"?',
    'options': ['Bobby Fischer', 'Garry Kasparov', 'Anatoly Karpov', 'Wilhelm Steinitz'],
    'correctIndex': 3,
  },
  {
    'question': 'What is the maximum number of pieces each player starts with in a game of chess?',
    'options': ['8', '16', '18', '20'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the goal of the game in chess?',
    'options': ['Checkmate the opponent’s king', 'Capture all pieces', 'Control the board', 'Get a stalemate'],
    'correctIndex': 0,
  },
  {
    'question': 'How many squares are there on a standard chessboard?',
    'options': ['64', '100', '72', '120'],
    'correctIndex': 0,
  },
  {
    'question': 'Which piece is allowed to move in an L-shape?',
    'options': ['Knight', 'Bishop', 'Rook', 'Queen'],
    'correctIndex': 0,
  },
  {
    'question': 'Which piece can move any number of squares in any direction?',
    'options': ['Rook', 'Bishop', 'Queen', 'King'],
    'correctIndex': 2,
  },
  {
    'question': 'What is it called when a player can move their king out of check?',
    'options': ['Stalemate', 'Checkmate', 'Castling', 'En passant'],
    'correctIndex': 2,
  },
  {
    'question': 'Which piece is the most powerful in chess?',
    'options': ['King', 'Queen', 'Rook', 'Bishop'],
    'correctIndex': 1,
  },
  {
    'question': 'What is the term for a situation where no legal moves are possible, resulting in a draw?',
    'options': ['Check', 'Stalemate', 'En passant', 'Checkmate'],
    'correctIndex': 1,
  },
  {
    'question': 'In which direction does a bishop move?',
    'options': ['Horizontally', 'Vertically', 'Diagonally', 'In any direction'],
    'correctIndex': 2,
  },
];
final List<Map<String, dynamic>> carromQuestions = [
  {
    'question': 'What is the main objective of the game of Carrom?',
    'options': ['To pot the queen', 'To pot all your pieces', 'To make the opponent miss', 'To break the carrom coins'],
    'correctIndex': 1,
  },
  {
    'question': 'Which piece is the most important in Carrom?',
    'options': ['White piece', 'Black piece', 'Red piece (Queen)', 'Yellow piece'],
    'correctIndex': 2,
  },
  {
    'question': 'What is the size of a standard Carrom board?',
    'options': ['30 inches', '32 inches', '29 inches', '28 inches'],
    'correctIndex': 1,
  },
  {
    'question': 'How many carrom coins are there in a standard game?',
    'options': ['12', '16', '24', '20'],
    'correctIndex': 1,
  },
  {
    'question': 'Which type of striker is used in Carrom?',
    'options': ['Round', 'Square', 'Oval', 'Rectangular'],
    'correctIndex': 0,
  },
  {
    'question': 'What is the term for potting the queen in Carrom?',
    'options': ['Covering the queen', 'Shining the queen', 'Clearing the queen', 'Scoring the queen'],
    'correctIndex': 0,
  },
  {
    'question': 'Which rule is followed when a player pots the queen?',
    'options': ['It’s a foul', 'The player must cover the queen by potting another coin', 'The game ends', 'The queen is returned to the board'],
    'correctIndex': 1,
  },
  {
    'question': 'What happens when a player commits a foul in Carrom?',
    'options': ['The opponent gets a free shot', 'The player loses the turn', 'The opponent gets two turns', 'The player loses a coin'],
    'correctIndex': 1,
  },
  {
    'question': 'How many points does a player get for potting a black coin?',
    'options': ['1 point', '2 points', '3 points', '4 points'],
    'correctIndex': 0,
  },
  {
    'question': 'Who is credited with the invention of Carrom?',
    'options': ['India', 'United States', 'France', 'Egypt'],
    'correctIndex': 0,
  },
];
