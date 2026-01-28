import 'package:adv_basics/widgets/bounced_button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AnswerButton extends StatelessWidget {
  const AnswerButton({
    super.key,
    required int answerIndex,
    required String answer,
    required bool isActive,
    required void Function(int) onChoose,
  }) : _answerIndex = answerIndex,
       _answer = answer,
       _isActive = isActive,
       _onChoose = onChoose;

  final int _answerIndex;
  final String _answer;
  final bool _isActive;
  final void Function(int) _onChoose;

  Icon generateIcon(bool isActive) {
    if (isActive) {
      return const Icon(
        Icons.check_circle,
        size: 32.0,
        color: Colors.blueAccent,
      );
    }

    return const Icon(
      Icons.circle_outlined,
      size: 32.0,
      color: Color.fromARGB(255, 5, 75, 105),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BouncedButton(
      onPressed: () {
        _onChoose(_answerIndex);
      },
      child: TextButton(
        onPressed: () {},
        style: TextButton.styleFrom(
          padding: const .symmetric(
            vertical: 20.0,
            horizontal: 20.0,
          ),
          minimumSize: const .fromHeight(60.0),
          side: const BorderSide(
            color: Color.fromARGB(255, 5, 75, 105),
            width: 5.0,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: .circular(20.0),
          ),
        ),
        child: Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Expanded(
              child: Text(
                _answer,
                style: GoogleFonts.lato(
                  color: Colors.white,
                  fontSize: 16.0,
                ),
                textAlign: .left,
              ),
            ),
            generateIcon(_isActive),
          ],
        ),
      ),
    );
  }
}
