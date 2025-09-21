import 'dart:ui';

import 'package:flutter/material.dart';

class BlurContainer extends StatelessWidget {

  final Widget child;

  const BlurContainer({super.key , required this.child});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(9),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 12.0,
          sigmaY: 12.0
        ),
        child: child,
      ),
    );
  }
}