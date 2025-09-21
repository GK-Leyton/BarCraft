import 'package:flutter/material.dart';
import 'package:palette_generator/palette_generator.dart';

/// Obtiene el color predominante de una imagen.
/// Si no logra calcularlo, devuelve un color por defecto.
Future<Color> getDominantColor(ImageProvider imageProvider) async {
  final PaletteGenerator generator =
      await PaletteGenerator.fromImageProvider(imageProvider);

  return generator.dominantColor?.color ?? Colors.grey; // fallback
}
