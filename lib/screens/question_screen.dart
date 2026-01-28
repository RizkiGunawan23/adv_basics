import 'package:adv_basics/data/questions.dart';
import 'package:adv_basics/widgets/answer_button.dart';
import 'package:adv_basics/widgets/bounced_button.dart';
import 'package:adv_basics/widgets/custom_divider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

typedef SaveAnswerFunction =
    void Function({
      required String question,
      required String answer,
    });

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({
    super.key,
    required SaveAnswerFunction onSaveAnswer,
    required VoidCallback onFinishQuiz,
  }) : _onSaveAnswer = onSaveAnswer,
       _onFinishQuiz = onFinishQuiz;

  final SaveAnswerFunction _onSaveAnswer;
  final VoidCallback _onFinishQuiz;

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  final _shuffledQuestions = List.of(questions);
  final List<String> _shuffledAnswers = [];
  final List<AnswerButton> _answerButtons = [];
  var _currentQuestionIndex = 0;
  late int _chosenAnswerIndex;
  var _isAnswered = false;

  @override
  void initState() {
    super.initState();

    _shuffledQuestions.shuffle();
    _shuffledAnswers.addAll(_shuffledQuestions.first.shuffledAnswers);
    _generateAnswerButtons(shuffledAnswers: _shuffledAnswers);
  }

  void _generateAnswerButtons({
    List<String>? shuffledAnswers,
    int? answerIndex,
  }) {
    _answerButtons.clear();

    for (var i = 0; i < _shuffledAnswers.length; i++) {
      _answerButtons.add(
        AnswerButton(
          answerIndex: i,
          answer: _shuffledAnswers.elementAt(i),
          isActive: answerIndex == i,
          onChoose: (int answerIndex) {
            _chooseAnswer(answerIndex);
          },
        ),
      );
    }
  }

  void _chooseAnswer(int answerIndex) {
    setState(() {
      _isAnswered = true;
      _chosenAnswerIndex = answerIndex;
      _generateAnswerButtons(answerIndex: answerIndex);
    });
  }

  void _answerQuestion() {
    if (!_isAnswered) {
      return;
    }

    final currentQuestion = _shuffledQuestions
        .elementAt(_currentQuestionIndex)
        .question;
    final currentAnswer = _shuffledAnswers.elementAt(_chosenAnswerIndex);

    widget._onSaveAnswer(
      question: currentQuestion,
      answer: currentAnswer,
    );

    _currentQuestionIndex++;
    _isAnswered = false;

    if (_currentQuestionIndex == _shuffledQuestions.length) {
      widget._onFinishQuiz();
      return;
    }

    setState(() {
      _shuffledAnswers.clear();
      _shuffledAnswers.addAll(
        _shuffledQuestions.elementAt(_currentQuestionIndex).shuffledAnswers,
      );
      _generateAnswerButtons(shuffledAnswers: _shuffledAnswers);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(
        vertical: 20.0,
        horizontal: 40.0,
      ),
      child: Column(
        mainAxisAlignment: .center,
        crossAxisAlignment: .start,
        spacing: 16.0,
        children: [
          Text(
            'Question ${_currentQuestionIndex + 1}/${_shuffledQuestions.length}',
            style: GoogleFonts.lato(
              color: const Color.fromARGB(255, 148, 154, 189),
              fontSize: 28.0,
              fontWeight: .bold,
            ),
            textAlign: .left,
          ),
          const CustomDivider(
            ratio: 750,
            color: Color.fromARGB(255, 65, 73, 108),
            height: 2,
          ),
          Text(
            _shuffledQuestions.elementAt(_currentQuestionIndex).question,
            style: GoogleFonts.lato(
              color: Colors.white,
              fontSize: 18.0,
            ),
          ),
          ..._answerButtons,
          BouncedButton(
            onPressed: _answerQuestion,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: const Color.fromARGB(255, 24, 121, 216),
                elevation: 5.0,
                padding: const .symmetric(
                  vertical: 20.0,
                  horizontal: 25.0,
                ),
                minimumSize: const .fromHeight(0),
              ),
              child: Text(
                'Next',
                style: GoogleFonts.lato(
                  fontSize: 20.0,
                  fontWeight: .bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
