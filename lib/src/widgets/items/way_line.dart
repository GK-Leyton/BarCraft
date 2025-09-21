import 'dart:math' as math;

import 'package:flutter/material.dart';

class WavyLine extends StatefulWidget {
  final double width;
  final double height;
  final Color color;

  const WavyLine({
    super.key,
    this.width = 200,
    this.height = 40,
    this.color = Colors.red,
  });

  @override
  State<WavyLine> createState() => _WavyLineState();
}

class _WavyLineState extends State<WavyLine>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return CustomPaint(
          size: Size(widget.width, widget.height),
          painter: _WavyLinePainter(
            progress: _controller.value,
            color: widget.color,
          ),
        );
      },
    );
  }
}

class _WavyLinePainter extends CustomPainter {
  final double progress;
  final Color color;

  _WavyLinePainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    final path = Path();
    for (double x = 0; x <= size.width; x++) {
      final y = size.height / 2 +
          math.sin((x / size.width * 2 * math.pi) + (progress * 2 * math.pi)) *
              10; // 10 = amplitud
      if (x == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _WavyLinePainter oldDelegate) =>
      oldDelegate.progress != progress;
}