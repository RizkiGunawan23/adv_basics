import 'package:adv_basics/screens/home_screen.dart';
import 'package:adv_basics/screens/question_screen.dart';
import 'package:adv_basics/screens/result_screen.dart';
import 'package:flutter/material.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  late Widget _activeScreen;
  final Map<String, String> _answeredQuestions = {};

  @override
  void initState() {
    super.initState();

    _activeScreen = HomeScreen(onPressed: _switchScreen);
  }

  void _switchScreen() {
    setState(() {
      _activeScreen = QuestionScreen(
        onSaveAnswer: _saveAnswer,
        onFinishQuiz: _finishQuiz,
      );
    });
  }

  void _saveAnswer({
    required String question,
    required String answer,
  }) {
    _answeredQuestions[question] = answer;
  }

  void _finishQuiz() {
    setState(() {
      _activeScreen = ResultScreen(
        answeredQuestions: _answeredQuestions,
        onRestartQuiz: _restartQuiz,
      );
    });
  }

  void _restartQuiz() {
    setState(() {
      _activeScreen = QuestionScreen(
        onSaveAnswer: _saveAnswer,
        onFinishQuiz: _finishQuiz,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: .topLeft,
              end: .bottomRight,
              colors: [
                Color.fromARGB(255, 37, 44, 74),
                Color.fromARGB(255, 50, 59, 104),
              ],
            ),
          ),
          child: _activeScreen,
        ),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
