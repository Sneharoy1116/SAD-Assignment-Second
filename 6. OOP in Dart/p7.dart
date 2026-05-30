import 'dart:io';

class Question {
  final String prompt;
  final List<String> options;
  final int correctIndex;

  Question(this.prompt, this.options, this.correctIndex);

  bool ask() {
    print('\n$prompt');
    for (var i = 0; i < options.length; i++) {
      print('${i + 1}. ${options[i]}');
    }
    stdout.write('Enter your answer (1-${options.length}): ');
    var input = stdin.readLineSync();
    if (input == null) {
      print('No input received.');
      return false;
    }

    var selected = int.tryParse(input);
    if (selected == null || selected < 1 || selected > options.length) {
      print('Invalid choice.');
      return false;
    }

    var correct = selected - 1 == correctIndex;
    if (correct) {
      print('Correct!');
    } else {
      print('Wrong. The correct answer is ${options[correctIndex]}.');
    }
    return correct;
  }
}

class Quiz {
  final List<Question> questions;
  int score = 0;

  Quiz(this.questions);

  void start() {
    print('Welcome to the Dart OOP Quiz!');
    for (var question in questions) {
      if (question.ask()) {
        score++;
      }
    }
    printScore();
  }

  void printScore() {
    print('\nQuiz complete.');
    print('Score: $score / ${questions.length}');
    var percent = (score / questions.length * 100).round();
    print('Percentage: $percent%');
  }
}

void main() {
  var questions = [
    Question('What is the capital of France?', ['Paris', 'Berlin', 'Madrid', 'Rome'], 0),
    Question('Which language is used for Flutter apps?', ['Java', 'Dart', 'Kotlin', 'Swift'], 1),
    Question('How many legs does a spider have?', ['6', '7', '8', '10'], 2),
  ];

  var quiz = Quiz(questions);
  quiz.start();
}
