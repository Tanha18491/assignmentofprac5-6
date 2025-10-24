import 'dart:io';

class Question {
  String questionText;
  List<String> options;
  int correctOption;

  Question(this.questionText, this.options, this.correctOption);

  bool isCorrect(int answer) {
    return answer == correctOption;
  }
}

class Quiz {
  List<Question> questions;
  int score = 0;

  Quiz(this.questions);

  void start() {
    print("Welcome to the Quiz!\n");

    for (int i = 0; i < questions.length; i++) {
      var q = questions[i];
      print("Q${i + 1}: ${q.questionText}");
      for (int j = 0; j < q.options.length; j++) {
        print("${j + 1}. ${q.options[j]}");
      }

      stdout.write("Enter your answer (1-${q.options.length}): ");
      int userAnswer = int.parse(stdin.readLineSync()!);

      if (q.isCorrect(userAnswer)) {
        print("✅ Correct!\n");
        score++;
      } else {
        print("❌ Wrong! Correct answer: ${q.options[q.correctOption - 1]}\n");
      }
    }

    print("🎉 Quiz Over! Your final score: $score/${questions.length}");
  }
}

void main() {
  List<Question> questionList = [
    Question("What is the capital of France?", [
      "Paris",
      "London",
      "Rome",
      "Berlin",
    ], 1),
    Question("Which language is used in Flutter?", [
      "Java",
      "Python",
      "Dart",
      "C++",
    ], 3),
    Question("What is 5 + 3?", ["6", "8", "9", "10"], 2),
  ];

  Quiz quiz = Quiz(questionList);
  quiz.start();
}
