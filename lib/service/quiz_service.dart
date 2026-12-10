import '../model/question.dart';
import '../model/quiz.dart';


class QuizService {
  late Quiz quiz;

  final Map<String, String> playerAnswers = {};

  QuizService() {
    _createQuestion();
  }

  void setPlayerAnswer(String questionId, String choiceId) {
  playerAnswers[questionId] = choiceId;
  }

  void _createQuestion() {
    Question q1 = const Question(
      id: 'q1',
      title: "Who is the best teacher?",
      possibleAnswers: ["ronan", "hongly", 'leangsiv'],
      goodAnswer: 'ronan',
    );
    Question q2 = const Question(
      id:'q2',
      title: "Which color is the best?",
      possibleAnswers: ["blue", "red", 'green'],
      goodAnswer: 'red',
    );

    List<Question> myQuestions = [q1, q2];
    quiz = Quiz(title: "Crazy Quizz", questions: myQuestions);
  }

  int getScore() {
    int score = 0;

    for (Question question in quiz.questions) {
      if (playerAnswers[question.id] ==
          question.goodAnswer) {
        score++;
      }
    }

    return score;
  }

  void reset() {
  playerAnswers.clear();
  }
  
}
