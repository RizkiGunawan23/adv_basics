import 'package:adv_basics/widgets/bounced_button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:transparent_image/transparent_image.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required VoidCallback onPressed,
  }) : _onPressed = onPressed;

  final VoidCallback _onPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: .min,
        mainAxisAlignment: .start,
        crossAxisAlignment: .center,
        spacing: 30.0,
        children: [
          FadeInImage(
            placeholder: MemoryImage(kTransparentImage),
            image: const AssetImage('assets/images/quiz-logo.png'),
            color: const Color.fromARGB(175, 255, 255, 255),
            width: 300.0,
          ),
          Text(
            'Learn Flutter the fun way!',
            style: GoogleFonts.lato(
              color: Colors.white,
              fontSize: 24.0,
              fontWeight: .bold,
            ),
          ),
          BouncedButton(
            onPressed: _onPressed,
            child: ElevatedButton.icon(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: const Color.fromARGB(255, 24, 121, 216),
                elevation: 5.0,
                padding: const .symmetric(
                  vertical: 20.0,
                  horizontal: 25.0,
                ),
              ),
              icon: const Icon(Icons.start),
              label: Text(
                'Start Quiz',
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
