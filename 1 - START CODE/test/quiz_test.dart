import 'package:my_first_project/domain/quiz.dart';
import 'package:test/test.dart';

main() {
  test('Quiz with UUIDs and ID references', () {
    Question q1 = Question(
      title: "4-2",
      choices: ["1", "2", "3"],
      goodChoice: "2",
      points: 50,
    );
    
    Question q2 = Question(
      title: "4+2", 
      choices: ["1", "2", "3"],
      goodChoice: "6",
      points: 50,
    );

    Quiz quiz = Quiz(questions: [q1, q2]);
    expect(q1.id, isNotEmpty);
    expect(q2.id, isNotEmpty);
    expect(quiz.id, isNotEmpty);
    expect(q1.id, isNot(equals(q2.id)));

    quiz.addAnswer(Answer(questionId: q1.id, answerChoice: "2"));
    quiz.addAnswer(Answer(questionId: q2.id, answerChoice: "6"));
    quiz.playerAnswer("TEST_PLAYER");

    expect(quiz.players["TEST_PLAYER"]!.playerPercentage, equals(100));
    expect(quiz.players["TEST_PLAYER"]!.playerScore, equals(100));

    expect(quiz.getQuestionById(q1.id), equals(q1));
    expect(quiz.getQuestionById("invalid_id"), isNull);
  });

  test('JSON serialization and deserialization', () {
    Question q1 = Question(
      title: "4-2",
      choices: ["1", "2", "3"],
      goodChoice: "2",
      points: 50,
    );

    Quiz originalQuiz = Quiz(questions: [q1]);
    originalQuiz.addAnswer(Answer(questionId: q1.id, answerChoice: "2"));
    originalQuiz.playerAnswer("JSON_TEST");

    var jsonData = originalQuiz.toJson();
    var restoredQuiz = Quiz.fromJson(jsonData);

    expect(restoredQuiz.questions.length, equals(1));
    expect(restoredQuiz.questions[0].title, equals("4-2"));
    expect(restoredQuiz.players["JSON_TEST"], isNotNull);
  });
}