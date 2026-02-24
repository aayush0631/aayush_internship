// lib/variables.dart
import 'dart:io';

void runVariables() {
  print('Enter a line:');

  String? line = stdin.readLineSync();

  if (line == null || line.isEmpty) {
    print('nothing entered');
  } else {
    int lineCount = line.length;
    print('Number of characters: $lineCount');
  }
}