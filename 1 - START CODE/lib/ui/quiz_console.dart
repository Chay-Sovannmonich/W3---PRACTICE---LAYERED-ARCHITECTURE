import 'dart:io';
import '../domain/quiz.dart';
import '../data/quiz_file_provider.dart';

class QuizConsole {
  Quiz quiz;
  QuizRepository? repository;

  QuizConsole({required this.quiz, this.repository});

  void startQuiz() {
    print('--- Welcome to the Quiz ---\n');

    while (true) {
      stdout.write('Your name: ');
      String? playerName = stdin.readLineSync()?.trim();

      if (playerName == null || playerName.isEmpty) {
        break;
      }
      print('');
      runQuizForPlayer(playerName);
      
      quiz.playerAnswer(playerName);
      
      displayPlayerResults(playerName);
      displayAllRankings();

      if (repository != null) {
        repository!.writeQuiz(quiz);
      }
      
      print('');
    }
    print('--- Quiz Finished ---');
  }

  void runQuizForPlayer(String playerName) {
    for (var question in quiz.questions) {
      print('Question: ${question.title} - (${question.points} points)');
      print('Choices: ${question.choices}');
      stdout.write('Your answer: ');
      String? userInput = stdin.readLineSync()?.trim();

      if (userInput != null && userInput.isNotEmpty) {
        Answer answer = Answer(
          questionId: question.id, 
          answerChoice: userInput,
        );
        quiz.addAnswer(answer);
      } else {
        print('No answer entered. Skipping question.');
      }
      print('');
    }
  }

  void displayPlayerResults(String playerName) {
    Player? player = quiz.players[playerName];
    if (player != null) {
      print('$playerName, your score in percentage: ${player.playerPercentage} %');
      print('$playerName, your score in points: ${player.playerScore}');
    }
  }

  void displayAllRankings() {
    var rankings = quiz.getPlayerRankings();
    if (rankings.isNotEmpty) {
      print('Current Rankings:');
      for (var player in rankings) {
        print('Player: ${player.name} Score:${player.playerPercentage}%');
      }
    }
  }
}