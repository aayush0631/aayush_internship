// import 'dart:io';

// // Enum declaration
// enum Depart { dotNet, flutter }

// // Class
// class Interns {
//   String? name;
//   Depart dpatName;

//   Interns({required this.name, required this.dpatName});

//   set setName(String? value) {
//     if (value != null && value.isNotEmpty) {
//       name = value;
//     } else {
//       print('Invalid name!');
//     }
//   }
// }

// void main() {
//   // Take user input
//   print('Enter your name:');
//   final String? userName = stdin.readLineSync();

//   print('Enter the department (flutter/dotNet):');
//   final String? userDepartment = stdin.readLineSync();

//   // Declare variable
//   Depart deprt;

//   if (userDepartment == 'flutter') {
//     deprt = Depart.flutter;
//   } else if (userDepartment == 'dotNet') {
//     deprt = Depart.dotNet;
//   } else {
//     print('Invalid department! Using default: dotNet');
//     deprt = Depart.dotNet; // default value
//   }

//   // Create instance
//   Interns intern1 = Interns(name: userName, dpatName: deprt);

//   // Print info
//   print('Name: ${intern1.name}, Department: ${intern1.dpatName}');
// }