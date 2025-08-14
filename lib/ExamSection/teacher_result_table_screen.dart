import 'package:flutter/material.dart';

class TeacherResultTableScreen extends StatelessWidget {
  // Dummy data. In real app, fetch this from backend
  final Map<String, List<Map<String, dynamic>>> subjectResults = {
    'Science': [
      {'name': 'Ajay', 'rollNo': '101', 'marks': 8},
      {'name': 'Priya', 'rollNo': '102', 'marks': 7},
    ],
    'Maths': [
      {'name': 'Ravi', 'rollNo': '201', 'marks': 10},
      {'name': 'Seema', 'rollNo': '202', 'marks': 9},
    ],
  };

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: subjectResults.keys.length,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Student Results'),
          bottom: TabBar(
            isScrollable: true,
            tabs: subjectResults.keys.map((subject) => Tab(text: subject)).toList(),
          ),
        ),
        body: TabBarView(
          children: subjectResults.keys.map((subject) {
            final results = subjectResults[subject]!;

            return ListView(
              padding: EdgeInsets.all(16),
              children: results.map((entry) {
                return Card(
                  child: ListTile(
                    title: Text('${entry['name']} (Roll No: ${entry['rollNo']})'),
                    trailing: Text('${entry['marks']} Marks'),
                  ),
                );
              }).toList(),
            );
          }).toList(),
        ),
      ),
    );
  }
}
