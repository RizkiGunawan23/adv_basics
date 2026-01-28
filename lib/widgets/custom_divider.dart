import 'package:flutter/material.dart';

class CustomDivider extends StatelessWidget {
  const CustomDivider({
    super.key,
    required int ratio,
    required Color color,
    required double height,
  }) : _ratio = ratio,
       _color = color,
       _height = height;

  final int _ratio;
  final Color _color;
  final double _height;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        _ratio ~/ 10,
        (index) => Expanded(
          child: Container(
            color: index % 2 == 0 ? Colors.transparent : _color,
            height: _height,
          ),
        ),
      ),
    );
  }
}
