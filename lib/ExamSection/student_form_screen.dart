import 'package:flutter/material.dart';
import 'student_test_screen.dart';

class StudentFormScreen extends StatefulWidget {
  @override
  _StudentFormScreenState createState() => _StudentFormScreenState();
}

class _StudentFormScreenState extends State<StudentFormScreen> {
  final _formKey = GlobalKey<FormState>();
  String name = '';
  String rollNo = '';
  String testCode = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Student Details')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Text('Enter Your Details', style: TextStyle(fontSize: 20)),
              TextFormField(
                decoration: InputDecoration(labelText: 'Full Name'),
                validator: (value) => value!.isEmpty ? 'Enter your name' : null,
                onSaved: (value) => name = value!,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Roll Number'),
                validator: (value) => value!.isEmpty ? 'Enter roll number' : null,
                onSaved: (value) => rollNo = value!,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Test Code'),
                validator: (value) => value!.isEmpty ? 'Enter test code' : null,
                onSaved: (value) => testCode = value!,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => StudentTestScreen(
                          studentName: name,
                          rollNo: rollNo,
                          testCode: testCode,
                        ),
                      ),
                    );
                  }
                },
                child: Text('Start Test'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
