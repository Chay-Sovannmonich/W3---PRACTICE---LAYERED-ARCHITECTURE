import 'dart:convert';
import 'dart:io';
import '../domain/quiz.dart';

class QuizRepository {
  final String filePath;

  QuizRepository(this.filePath);

  Quiz readQuiz() {
    final file = File(filePath);
    
    if (!file.existsSync()) {
      throw Exception('Quiz file not found at: $filePath');
    }

    final content = file.readAsStringSync();
    final data = jsonDecode(content);

    return Quiz.fromJson(data);
  }

  void writeQuiz(Quiz quiz) {
    final file = File(filePath);
    final jsonData = quiz.toJson();
    final jsonString = jsonEncode(jsonData);
    
    file.writeAsStringSync(jsonString);
    print('Quiz saved to: $filePath');
  }

  void createSampleQuiz() {
    final sampleQuiz = Quiz(questions: [
      Question(
        title: "3 + 3 = ?",
        choices: ["2", "3", "6"],
        goodChoice: "6",
        points: 50,
      ),
      Question(
        title: "2 + 2 = ?",
        choices: ["2", "4", "5"],
        goodChoice: "4",
        points: 50,
      ),
      Question(
        title: "Capital of France?",
        choices: ["London", "Paris", "Berlin"],
        goodChoice: "Paris",
        points: 30,
      ),
    ]);

    writeQuiz(sampleQuiz);
  }
}