// import 'package:my_first_dart_project/my_first_dart_project.dart' as my_first_dart_project;
// import 'package:my_first_dart_project/variables.dart' as variables;
// import 'dart:math';
// import 'dart:vmservice_io';
// import 'package:my_first_dart_project/datatype.dart' as datatypes;

// import 'package:my_first_dart_project/lists.dart' as lists;
import 'package:my_first_dart_project/week_3/inheritence.dart' as classes;



// void main(){
//   classes.main();

// }

import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

// MyApp is the root widget of the application
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomePage(),
    );
  }
}

// HomePage is the main screen of the app
class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          
        // Set the background color of the app bar
        backgroundColor: Colors.green,
        
        // Set the title of the app bar
        title: const Text("GeeksforGeeks"),
      ),
      
      // The main body of the scaffold
      body: const Center(
        
        // Display a centered text widget
        child: Text(
          "Hello Geeks!!",
          
          // Apply text styling
          style: TextStyle(
            
            // Set font size
            fontSize: 24,          
            
            // Set font weight
            fontWeight: FontWeight.bold, 
          ),
        ),
      ),
    );
  }
}