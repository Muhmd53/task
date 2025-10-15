import 'package:flutter/material.dart';

class MoodSegment {
  final String name;
  final List<Color> colors;
  final String centerEmoji;
  final String subtitle;

  const MoodSegment({
    required this.name,
    required this.colors,
    required this.centerEmoji,
    this.subtitle = '',
  });
}
