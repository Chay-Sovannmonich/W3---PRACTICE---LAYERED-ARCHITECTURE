import 'domain/quiz.dart';
import 'ui/quiz_console.dart';
import 'data/quiz_file_provider.dart';

void main() {
  const quizFilePath = 'quiz_data.json';
  final repository = QuizRepository(quizFilePath);

  try {
    print('Loading quiz from file...');
    final quiz = repository.readQuiz();
    print('Quiz loaded successfully!');
    
    final console = QuizConsole(quiz: quiz, repository: repository);
    console.startQuiz();   
  } catch (e) {
    print('No quiz file found. Creating sample quiz...');
    repository.createSampleQuiz();
    
    final quiz = repository.readQuiz();
    final console = QuizConsole(quiz: quiz, repository: repository);
    console.startQuiz();
  }
}