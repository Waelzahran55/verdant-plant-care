import 'package:flutter/material.dart';

import '../../../data/models/plant.dart';

class PlantArt {
  const PlantArt._();

  static IconData icon(PlantKind kind) {
    switch (kind) {
      case PlantKind.monstera:
        return Icons.local_florist;
      case PlantKind.fern:
        return Icons.grass;
      case PlantKind.cactus:
        return Icons.filter_vintage;
      case PlantKind.snakePlant:
        return Icons.spa;
      case PlantKind.peaceLily:
        return Icons.eco;
      case PlantKind.basil:
        return Icons.yard;
    }
  }

  static List<Color> gradient(PlantKind kind) {
    switch (kind) {
      case PlantKind.monstera:
        return const <Color>[Color(0xFF2F6B4F), Color(0xFF58A27A)];
      case PlantKind.fern:
        return const <Color>[Color(0xFF3C7A5C), Color(0xFF8CC0A1)];
      case PlantKind.cactus:
        return const <Color>[Color(0xFF7A6A3C), Color(0xFFC0A468)];
      case PlantKind.snakePlant:
        return const <Color>[Color(0xFF35564A), Color(0xFF6E9C86)];
      case PlantKind.peaceLily:
        return const <Color>[Color(0xFF4A6B7A), Color(0xFF93B8C0)];
      case PlantKind.basil:
        return const <Color>[Color(0xFF4C7A3C), Color(0xFF9CC068)];
    }
  }

  static String sunlightLabel(Sunlight sunlight) {
    switch (sunlight) {
      case Sunlight.low:
        return 'Low light';
      case Sunlight.medium:
        return 'Medium light';
      case Sunlight.bright:
        return 'Bright light';
    }
  }

  static IconData sunlightIcon(Sunlight sunlight) {
    switch (sunlight) {
      case Sunlight.low:
        return Icons.brightness_low;
      case Sunlight.medium:
        return Icons.brightness_medium;
      case Sunlight.bright:
        return Icons.brightness_high;
    }
  }
}
