import 'dart:io'; // Needed to read input

int firstPrint() {

  // //single line comment 
  // // Ask the user for the first n
  // print('Enter first number:');
  // String? inputA = stdin.readLineSync();
  // int a = int.parse(inputA!);           // Convert string to int

  // /*multi line commetn
  // parse nullsaftey and also input form the user 
  // */

  // // secong no
  // print('Enter second number:');
  // String? inputB = stdin.readLineSync();
  // int b = int.parse(inputB!);

  // print('enter the third no');
  // String? inputC= stdin.readLineSync();
  // int c = int.parse(inputC!);

  var a,b,c,sum;
  a=3;
  b=4;
  c=3;
  var option =['sum','diff'];
  if (a<(b+c))
  {
    sum = a + b + c;
    print('The ${option[0]} is: $sum');
 }

  else 
  {
   sum = a-b-c;
   print('The ${option[1]} is: $sum');
  }
  
  return sum;
}