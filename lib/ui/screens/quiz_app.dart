import 'package:flutter/material.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';
import 'questions/question_screen.dart';
import 'result/result_screen.dart';

enum AppScreen { welcome, question1, question2, result }

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  AppScreen currentScreen = AppScreen.welcome;
  void onStartPressed() {
    // todo: Navigate to the question screen
    setState(() {
      currentScreen = AppScreen.question1;
    });
  }

  void onAnswerSelected(String answer) {
    // todo: Navigate to the next question
    if (currentScreen == AppScreen.question1) {
      widget.quizService.setPlayerAnswer('q1', answer);

      setState(() {
        currentScreen = AppScreen.question2;
      });
    } else if (currentScreen == AppScreen.question2) {
      widget.quizService.setPlayerAnswer('q2', answer);

      setState(() {
        currentScreen = AppScreen.result;
      });
    }
  }

  void onReStartPressed() {
    // todo: Navigate to the welcome screen
    widget.quizService.reset();

    setState(() {
      currentScreen = AppScreen.welcome;
    });
  }

  Widget _getScreen() {
    switch (currentScreen) {
      case AppScreen.welcome:
        return WelcomeScreen(
          title: widget.quizService.quiz.title,
          onStartPresssed: onStartPressed,
        );

      case AppScreen.question1:
        return QuestionScreen(
          question: widget.quizService.quiz.questions[0],
          onAnswerSelected: onAnswerSelected,
        );

      case AppScreen.question2:
        return QuestionScreen(
          question: widget.quizService.quiz.questions[1],
          onAnswerSelected: onAnswerSelected,
        );

      case AppScreen.result:
        return ResultScreen(
          score: widget.quizService.getScore(),
          totalQuestions: widget.quizService.quiz.questions.length,
          onReStartPressed: onReStartPressed,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          // Temporary welcome screen !! To be updated
          child: _getScreen(),
        ),
      ),
    );
  }
}
