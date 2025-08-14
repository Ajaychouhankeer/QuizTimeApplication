import 'package:flutter/material.dart';
import 'question_entry_screen.dart';

class ObjectiveTestFormScreen extends StatefulWidget {
  @override
  _ObjectiveTestFormScreenState createState() => _ObjectiveTestFormScreenState();
}

class _ObjectiveTestFormScreenState extends State<ObjectiveTestFormScreen> {
  final _formKey = GlobalKey<FormState>();
  String subject = '';
  int totalQuestions = 0;
  int marksPerQuestion = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Create Objective Test')),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  decoration: InputDecoration(labelText: 'Subject Name'),
                  validator: (value) =>
                  value == null || value.isEmpty ? 'Enter subject name' : null,
                  onSaved: (value) => subject = value!,
                ),
                TextFormField(
                  decoration: InputDecoration(labelText: 'Total Questions'),
                  keyboardType: TextInputType.number,
                  validator: (value) =>
                  value == null || value.isEmpty ? 'Enter number of questions' : null,
                  onSaved: (value) => totalQuestions = int.parse(value!),
                ),
                TextFormField(
                  decoration: InputDecoration(labelText: 'Marks per Question'),
                  keyboardType: TextInputType.number,
                  validator: (value) =>
                  value == null || value.isEmpty ? 'Enter marks per question' : null,
                  onSaved: (value) => marksPerQuestion = int.parse(value!),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => QuestionEntryScreen(
                            subject: subject,
                            totalQuestions: totalQuestions,
                            marksPerQuestion: marksPerQuestion,
                          ),
                        ),
                      );
                    }
                  },
                  child: Text('Next'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
