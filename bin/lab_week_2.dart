import 'dart:io';

void main() {
  // --- Start of Flowchart Logic ---

  // Initialize variables
  List<String> listOfWords = [
    'Banana',
    'Ear',
    'Apple',
    'Blue',
    'Destruction',
    'Security',
    'Cat',
  ];

  // Select a word without the dart:math library by using the current time
  int randomIndex = DateTime.now().millisecond % listOfWords.length;
  String randomWord = listOfWords[randomIndex].toUpperCase();

  List<String> letterGuess = List.filled(randomWord.length, '_');
  int lives = 6;
  List<String> lettersGuessed = [];

  print("Welcome to the word guessing game! Let's start playing.");

  // Main game loop (while LetterGuess.join('') != RandomWord AND Lives > 0)
  while (letterGuess.join('') != randomWord && lives > 0) {
    print("\n");
    print("Current Word: ${letterGuess.join(' ')}");
    print("Lives Left: $lives");
    print("Letters Guessed: ${lettersGuessed.join(', ')}");

    String? userInput;

    // Loop until a valid single-letter input is provided
    while (true) {
      stdout.write("Enter a single letter: ");
      userInput = stdin.readLineSync()?.trim().toUpperCase();

      if (userInput == null || userInput.isEmpty) {
        print("Please enter a letter.");
        continue;
      }

      if (userInput.length > 1) {
        print("Please enter only ONE letter at a time.");
        // ⚠️ Do NOT consume a life here
        continue;
      }

      if (!RegExp(r'^[A-Z]$').hasMatch(userInput)) {
        print("Invalid input. Please enter a letter A-Z.");
        continue;
      }

      if (lettersGuessed.contains(userInput)) {
        print("You already chose this letter. Try another one.");
        continue;
      }

      // Valid input
      lettersGuessed.add(userInput);
      break;
    }

    // At this point, userInput is guaranteed to be a single unused letter
    if (randomWord.contains(userInput!)) {
      print("Correct guess!");
      for (int i = 0; i < randomWord.length; i++) {
        if (randomWord[i] == userInput) {
          letterGuess[i] = userInput;
        }
      }
    } else {
      print("Incorrect guess. You lose a life.");
      lives--;
    }
  }

  // --- End of game logic ---
  print("\n");
  if (letterGuess.join('') == randomWord) {
    print("Well done! The word was '$randomWord'. You won!");
    print("Score: ${lives * 10} points");
  } else {
    print("You're out of lives. The word was '$randomWord'. You lost.");
  }
}
