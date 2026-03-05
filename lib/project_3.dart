import 'dart:io';

void main() {
  String? input;

  print('Enter the string here:');

  try {
    input = stdin.readLineSync();
  } catch (e) {
    print('Error reading input: $e');
    return;
  }

  // Validate input
  if (input == null || input.trim().isEmpty) {
    print('No string entered. Please provide a valid string.');
    return;
  }

  if (input.trim().length < 2) {
    print('Input too short to process.');
    return;
  }

  // Split into sentences (ending with . or ? or !)
  List<String> sentences;
  try {
    sentences = splitIntoSentences(input);
    if (sentences.isEmpty) {
      print('No valid sentences found in the input.');
      return;
    }
    print('\nSentences:');
    sentences.forEach((s) => print('- $s'));
    print('Number of sentences: ${sentences.length}');
  } catch (e) {
    print('Error splitting into sentences: $e');
    return;
  }

  // Split sentences into words (by space or comma)
  List<String> words;
  try {
    words = splitIntoWords(sentences);
    if (words.isEmpty) {
      print('No words found in the input.');
      return;
    }
    words.sort();
  } catch (e) {
    print('Error splitting into words: $e');
    return;
  }

  // Extract and count numbers
  try {
    List<int> numbers = words
        .where((e) => int.tryParse(e) != null)
        .map((e) => int.parse(e))
        .toList();

    if (numbers.isNotEmpty) {
      Map<int, int> numCounts = countNumbers(numbers);
      print('\nNumbers found:');
      numCounts.forEach((num, rep) => print('  $num : $rep time(s)'));
    } else {
      print('\nNo numbers found in the input.');
    }

    // Remove numbers from words
    words = words.where((e) => int.tryParse(e) == null).toList();
  } catch (e) {
    print('Error processing numbers: $e');
    return;
  }

  print('Total number of words (excluding numbers): ${words.length}');

  // Count repeated words
  try {
    Map<String, int> wordCounts = countWordRepetition(words);
    print('\nWord repetitions:');
    wordCounts.forEach((word, count) => print('  $word: $count'));
    print('Total unique words: ${wordCounts.length}');
  } catch (e) {
    print('Error counting word repetitions: $e');
    return;
  }

  // Word case options loop
  String? choice;
  do {
    try {
      changeWordCase(words);
    } catch (e) {
      print('Error changing word case: $e');
    }

    print('\nDo you want to see another option? (Y/N)');
    try {
      choice = stdin.readLineSync();
      if (choice == null) {
        print('No input received. Exiting.');
        break;
      }
      // Validate choice — must be Y or N
      if (!['Y', 'N', 'y', 'n'].contains(choice.trim())) {
        print('Invalid choice. Please enter Y or N.');
        choice = 'Y'; // keep looping so user can try again
      }
    } catch (e) {
      print('Error reading choice: $e');
      break;
    }
  } while (choice.toUpperCase() == 'Y');

  print('\nGoodbye!');
}

/// Splits input into sentences ending with . or ? or !
List<String> splitIntoSentences(String text) {
  if (text.trim().isEmpty) {
    throw ArgumentError('Text cannot be empty.');
  }
  return text
      .split(RegExp(r'[.?!]'))
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .toList();
}

/// Splits sentences into individual words (by space or comma)
List<String> splitIntoWords(List<String> sentences) {
  if (sentences.isEmpty) {
    throw ArgumentError('Sentence list cannot be empty.');
  }

  // Fixed: was modifying the list while iterating — now builds a new list
  List<String> allWords = [];
  for (var sentence in sentences) {
    allWords.addAll(
      sentence
          .split(RegExp(r'[ ,]'))
          .map((w) => w.trim())
          .where((w) => w.isNotEmpty),
    );
  }
  return allWords;
}

/// Counts how many times each word appears
Map<String, int> countWordRepetition(List<String> words) {
  if (words.isEmpty) {
    throw ArgumentError('Word list cannot be empty.');
  }
  Map<String, int> wordCountMap = {};
  for (var word in words) {
    wordCountMap[word] = (wordCountMap[word] ?? 0) + 1;
  }
  return wordCountMap;
}

/// Counts how many times each number appears
Map<int, int> countNumbers(List<int> numbers) {
  if (numbers.isEmpty) {
    throw ArgumentError('Number list cannot be empty.');
  }
  Map<int, int> numCountMap = {};
  for (var n in numbers) {
    numCountMap[n] = (numCountMap[n] ?? 0) + 1;
  }
  return numCountMap;
}

/// Lets the user transform word casing or see letter breakdowns
void changeWordCase(List<String> words) {
  if (words.isEmpty) {
    throw ArgumentError('No words available to transform.');
  }

  print('''
Choose an option:
1) Uppercase
2) Lowercase
3) Title Case
4) Show letters of each word
''');

  String? raw;
  try {
    raw = stdin.readLineSync();
  } catch (e) {
    throw Exception('Failed to read option: $e');
  }

  if (raw == null || raw.trim().isEmpty) {
    print('No option entered. Skipping.');
    return;
  }

  int? option = int.tryParse(raw.trim());
  if (option == null) {
    print('Invalid input: "$raw" is not a number. Please enter 1–4.');
    return;
  }
  if (option < 1 || option > 4) {
    print('Invalid option: $option. Please choose between 1 and 4.');
    return;
  }

  try {
    switch (option) {
      case 1:
        List<String> upper = words.map((w) => w.toUpperCase()).toList();
        print('\nUppercase words: $upper');
        break;
      case 2:
        List<String> lower = words.map((w) => w.toLowerCase()).toList();
        print('\nLowercase words: $lower');
        break;
      case 3:
        List<String> titled = words.map((w) {
          if (w.isEmpty) return w;
          return '${w[0].toUpperCase()}${w.substring(1).toLowerCase()}';
        }).toList();
        print('\nTitle case words: $titled');
        break;
      case 4:
        print('\nWords split into letters:');
        for (var word in words) {
          print('  $word -> ${word.split('')}');
        }
        break;
    }
  } catch (e) {
    throw Exception('Error during case transformation: $e');
  }
}