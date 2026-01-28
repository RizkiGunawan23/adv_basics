class QuizQuestion {
  const QuizQuestion(
    this._question,
    this._answers,
  );

  final String _question;
  final List<String> _answers;

  String get question => _question;

  List<String> get answers => _answers;

  String get correctAnswer => _answers.first;

  List<String> get shuffledAnswers {
    final answers = List.of(_answers);
    answers.shuffle();
    return answers;
  }
}
