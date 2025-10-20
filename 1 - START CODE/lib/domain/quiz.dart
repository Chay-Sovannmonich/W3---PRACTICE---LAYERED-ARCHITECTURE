import 'package:uuid/uuid.dart';

var uuid = Uuid();

class Question {
  final String id;
  final String title;
  final List<String> choices;
  final String goodChoice;
  final int points;

  Question({
    String? id,
    required this.title,
    required this.choices,
    required this.goodChoice,
    this.points = 1,
  }) : id = id ?? uuid.v4();

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'choices': choices,
      'goodChoice': goodChoice,
      'points': points,
    };
  }

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'],
      title: json['title'],
      choices: List<String>.from(json['choices']),
      goodChoice: json['goodChoice'],
      points: json['points'] ?? 1,
    );
  }
}

class Answer {
  final String id;
  final String questionId;
  final String answerChoice;

  Answer({
    String? id,
    required this.questionId,
    required this.answerChoice,
  }) : id = id ?? uuid.v4();

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'questionId': questionId,
      'answerChoice': answerChoice,
    };
  }

  factory Answer.fromJson(Map<String, dynamic> json) {
    return Answer(
      id: json['id'],
      questionId: json['questionId'],
      answerChoice: json['answerChoice'],
    );
  }
}

class Player {
  final String id;
  final String name;
  final int playerScore;
  final int playerPercentage;

  Player({
    String? id,
    required this.name,
    required this.playerScore,
    required this.playerPercentage,
  }) : id = id ?? uuid.v4();

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'playerScore': playerScore,
      'playerPercentage': playerPercentage,
    };
  }

  factory Player.fromJson(Map<String, dynamic> json) {
    return Player(
      id: json['id'],
      name: json['name'],
      playerScore: json['playerScore'],
      playerPercentage: json['playerPercentage'],
    );
  }
}

class Quiz {
  final String id;
  List<Question> questions;
  List<Answer> answers = [];
  Map<String, Player> players = {};

  Quiz({
    String? id,
    required this.questions,
  }) : id = id ?? uuid.v4();

  void addAnswer(Answer answer) {
    this.answers.add(answer);
  }

  void playerAnswer(String playerName) {
    int playerScorePoint = getScoreInPoints();
    int playerScorePercentage = getScoreInPercentage();

    players[playerName] = Player(
      name: playerName,
      playerScore: playerScorePoint,
      playerPercentage: playerScorePercentage,
    );

    answers.clear();
  }

  int getScoreInPercentage() {
    int totalScore = 0;
    int maxScore = 0;

    for (Answer answer in answers) {
      Question? question = getQuestionById(answer.questionId);
      if (question != null && answer.answerChoice == question.goodChoice) {
        totalScore += question.points;
      }
      if (question != null) {
        maxScore += question.points;
      }
    }

    if (maxScore > 0) {
      return ((totalScore / maxScore) * 100).toInt();
    } else {
      return 0;
    }
  }

  int getScoreInPoints() {
    int totalPoints = 0;
    for (Answer answer in answers) {
      Question? question = getQuestionById(answer.questionId);
      if (question != null && answer.answerChoice == question.goodChoice) {
        totalPoints += question.points;
      }
    }
    return totalPoints;
  }

  List<Player> getPlayerRankings() {
    return players.values.toList()
      ..sort((a, b) => b.playerPercentage.compareTo(a.playerPercentage));
  }

  Question? getQuestionById(String id) {
    try {
      return questions.firstWhere((question) => question.id == id);
    } catch (e) {
      return null;
    }
  }

  Answer? getAnswerById(String id) {
    try {
      return answers.firstWhere((answer) => answer.id == id);
    } catch (e) {
      return null;
    }
  }

  Player? getPlayerById(String id) {
    try {
      return players.values.firstWhere((player) => player.id == id);
    } catch (e) {
      return null;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'questions': questions.map((q) => q.toJson()).toList(),
      'answers': answers.map((a) => a.toJson()).toList(),
      'players': players.values.map((p) => p.toJson()).toList(),
    };
  }

  factory Quiz.fromJson(Map<String, dynamic> json) {
    var quiz = Quiz(
      id: json['id'],
      questions: (json['questions'] as List)
          .map((q) => Question.fromJson(q))
          .toList(),
    );

    if (json['answers'] != null) {
      quiz.answers = (json['answers'] as List)
          .map((a) => Answer.fromJson(a))
          .toList();
    }

    if (json['players'] != null) {
      for (var playerJson in json['players']) {
        var player = Player.fromJson(playerJson);
        quiz.players[player.name] = player;
      }
    }

    return quiz;
  }
}