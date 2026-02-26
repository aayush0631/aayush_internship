// void main() {
//   String a = 'My name is aayush. i am very good boy.hello';
//   List<String> parts = a.split(".");  // store the result in a list
//   String name ='aayush';
//   String newName='avishek';
  
//   print(parts); 
//   print(a.substring(1,5));
//   print(a.trim());
//   print(a.length);
//   print(a.toLowerCase());
//   print(a.codeUnitAt(14));
//   print(a.runes);
//   print(a.replaceFirst(name ,newName));
// }
import 'dart:io';

void main() {
  print('What is your name:');

  // Read input from user
  String? name = stdin.readLineSync();

  // Check if name is empty or null
  if (name == null || name.isEmpty) {
    print('No name entered!');
  } else {
    print('Hello, $name!');
  }
}

