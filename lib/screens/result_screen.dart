import 'dart:core';

import 'package:adv_basics/data/questions.dart';
import 'package:adv_basics/widgets/bounced_button.dart';
import 'package:adv_basics/widgets/result_summary.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required Map<String, String> answeredQuestions,
    required VoidCallback onRestartQuiz,
  }) : _answeredQuestions = answeredQuestions,
       _onRestartQuiz = onRestartQuiz;

  final Map<String, String> _answeredQuestions;
  final VoidCallback _onRestartQuiz;

  List<Map<String, String>> _calculateResult() {
    List<Map<String, String>> calculatedResult = [];

    for (final answeredQuestion in _answeredQuestions.entries) {
      final question = answeredQuestion.key;
      final answer = answeredQuestion.value;
      final correctAnswer = questions
          .where((quizQuestion) => quizQuestion.question == question)
          .first
          .correctAnswer;

      calculatedResult.add({
        'question': question,
        'answer': answer,
        'correctAnswer': correctAnswer,
      });
    }

    return calculatedResult;
  }

  int _calculatedTotalCorrectAnswer(
    List<Map<String, String>> calculatedResults,
  ) {
    return calculatedResults
        .map(
          (calculatedResult) =>
              calculatedResult['answer'] == calculatedResult['correctAnswer'],
        )
        .where((isCorrect) => isCorrect)
        .length;
  }

  @override
  Widget build(BuildContext context) {
    final calculatedResults = _calculateResult();
    final totalCorrectAnswer = _calculatedTotalCorrectAnswer(calculatedResults);
    final totalQuestion = calculatedResults.length;

    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const .all(40.0),
        child: Column(
          mainAxisAlignment: .center,
          spacing: 20.0,
          children: [
            Text(
              'You answered $totalCorrectAnswer out of $totalQuestion questions correctly!',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 23.0,
              ),
              textAlign: .center,
            ),
            ResultSummary(
              calculatedResults: calculatedResults,
              totalCorrectAnswer: totalCorrectAnswer,
            ),
            BouncedButton(
              onPressed: _onRestartQuiz,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: const Color.fromARGB(255, 24, 121, 216),
                  elevation: 5.0,
                  padding: const EdgeInsets.symmetric(
                    vertical: 20.0,
                    horizontal: 25.0,
                  ),
                  minimumSize: const Size.fromHeight(0),
                ),
                child: Row(
                  mainAxisAlignment: .center,
                  spacing: 4.0,
                  children: [
                    const Icon(
                      Icons.restart_alt,
                      size: 24.0,
                    ),
                    Text(
                      'Restart Quiz!',
                      style: GoogleFonts.lato(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
