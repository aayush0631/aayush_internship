import 'dart:io';

void main() {
  String? input;

  //asking user to enter the string 
  print('enter the string here:');
  input = stdin.readLineSync();

  late List<String> words = [];

  if (input == null) {
    print('no string entered');
  } else {
    //seperate the sentences 
    final List<String> sentences = input.split('.').map((e) => e.trim()).toList();
    sentences.map((e) => e[0].toUpperCase());
    print(sentences);
    int noOfSentences = sentences.length;
    print('no of sentences are:$noOfSentences');

    //seperating the words 
    for (var sentence in sentences) {
      words.addAll(sentence.split(' ').map((e)=>e.trim()));
    }
    int noOfWord = words.length;
    words.sort();
    print(words);
    print('no of total words are:$noOfWord');

    //removing the words and counting the repeted ones 
    Set uniqueWord= words.toSet();
    int noOfUniqueWord=uniqueWord.length;

    Map<String,int> wordsRep={for(String w in uniqueWord) w : 0};

    //printing the words repeated and no of times repeated
    for(var w in words){
      if(wordsRep.containsKey(w)){
        wordsRep[w] = wordsRep[w]! + 1;
      }
    }
    print ('''words ${wordsRep.keys} repetation ${wordsRep.entries}''');
    print('total no of words $noOfUniqueWord');

    //changein the case of words 
    void choose(){
      print('''options:
      1)uppercase
      2)lowercase
      3)titlecase'''
      );
      int option = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

      switch(option){
          case 1:
          words = words.map((e) => e.toUpperCase()).toList();
          print('uppercase $words');
          break;
          case 2:
          words = words.map((e) => e.toLowerCase()).toList();
          print('lowerrcase $words');
          break;
          case 3:
          words = words.map((e) => e.isNotEmpty ? e[0].toUpperCase() + e.substring(1).toLowerCase() : e).toList();
          print('title case $words');
          break;
          default :
          print('not valid option');
      }
    }

    //asking the suers if they wanna see other oprions
    var ask;
    do {
      choose();
      print('Do you want to see another? (Y/N)');
      ask = stdin.readLineSync();
    } while (ask != null && ask.toUpperCase() == 'Y');

  }
}