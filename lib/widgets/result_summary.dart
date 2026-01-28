import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ResultSummary extends StatelessWidget {
  const ResultSummary({
    super.key,
    required List<Map<String, String>> calculatedResults,
    required int totalCorrectAnswer,
  }) : _calculatedResults = calculatedResults;

  final List<Map<String, String>> _calculatedResults;

  @override
  Widget build(BuildContext context) {
    var questionNumber = 0;

    return Container(
      padding: const .all(14.0),
      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 37, 44, 74),
        borderRadius: .all(.circular(20.0)),
      ),
      height: 450.0,
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: .center,
          crossAxisAlignment: .start,
          spacing: 24.0,
          children: [
            ..._calculatedResults.map((calculatedResult) {
              questionNumber++;
              return Row(
                spacing: 16.0,
                children: [
                  Container(
                    alignment: .center,
                    padding: const .all(2.0),
                    decoration: ShapeDecoration(
                      color:
                          calculatedResult['answer'] ==
                              calculatedResult['correctAnswer']
                          ? const Color.fromARGB(255, 71, 214, 141)
                          : const Color.fromARGB(255, 248, 72, 102),
                      shape: const CircleBorder(),
                    ),
                    width: 32.0,
                    child: Text(
                      '$questionNumber',
                      style: GoogleFonts.lato(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          calculatedResult['question']!,
                          style: GoogleFonts.lato(
                            color: Colors.white,
                            fontSize: 18.0,
                            fontWeight: .bold,
                          ),
                        ),
                        const SizedBox(
                          height: 6.0,
                        ),
                        Text(
                          calculatedResult['answer']!,
                          style: GoogleFonts.lato(
                            color: const Color.fromARGB(128, 255, 255, 255),
                            fontSize: 16.0,
                          ),
                        ),
                        Text(
                          calculatedResult['correctAnswer']!,
                          style: GoogleFonts.lato(
                            color: const Color.fromARGB(255, 44, 255, 153),
                            fontSize: 16.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}
