import 'package:flutter/material.dart';

class BouncedButton extends StatefulWidget {
  const BouncedButton({
    required Widget child,
    required VoidCallback onPressed,
    super.key,
  }) : _child = child,
       _onPressed = onPressed;

  final Widget _child;
  final VoidCallback _onPressed;

  @override
  State<BouncedButton> createState() => _BouncedButtonState();
}

class _BouncedButtonState extends State<BouncedButton>
    with SingleTickerProviderStateMixin {
  late double _scale;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      lowerBound: 0.0,
      upperBound: 0.1,
    );
    _controller.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _scale = 1 - _controller.value;
    return Listener(
      onPointerDown: (PointerDownEvent event) {
        _controller.forward();
      },
      onPointerUp: (PointerUpEvent event) {
        _controller.reverse();
        widget._onPressed();
      },
      child: Transform.scale(
        scale: _scale,
        child: widget._child,
      ),
    );
  }
}
