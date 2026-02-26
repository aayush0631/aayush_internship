// import 'dart:io';
// import 'dart:vmservice_io';

// final growableList = List<int>.empty(growable: true);
// final fixedList = List<int>.filled(5,0);
// final fixedLis = List<int>.filled(5,0);
// final growableString =<String>[];
// void main(){
//     var liss = <String>['aaayush']; // Dart infers List<String>
//   liss.add('rukesh');
//   print(liss); // [rukesh]
//   liss.addAll({'suyash','suchana'});
//   print(liss);
//   print(liss.indexOf('rukesh'));
//   liss.removeAt(0);
//   print(liss);
  
//   List<List<String>> internWithName=List.empty(growable: true);
//   print('enter the no of interns ');
//   int n=stdin.readByteSync();

//   List<int> num=List.filled(5,0);
//   List<String> str= List.filled(5, '');


//   for (int i = 0; i < num.length; i++) {
//     print('Enter number ${i + 1}:');
//     num[i] = int.parse(stdin.readLineSync()!);
//   }
//   str = num.map((e) => e.toString()).toList();
//   for (String item in str)
//   {
//     print(item);
//   }
// }

void main(){
  List<int> rollNo = [1,2,3,4,5,6];
  List<String> names = ['aaayush','suchana','rukesh','suyash'];

  print(names);

  var name =names.map((e) => e.toUpperCase());

  print(name);

  name=names.map((e) => e[0].toUpperCase());

  print(name);

  name =names.where((e) => e[0]!='a');

  print(name);

  int total = rollNo.reduce((a,b)=>(a+b));
  print(total);

  rollNo.forEach((e) => print('hello roll no $e'));

  rollNo
} 
