import 'package:flutter/material.dart';
import 'package:task/models/mood_segments.dart';

const List<MoodSegment> moods = [
  MoodSegment(
    name: 'Happy',
    colors: [Color(0xFFFFAF9C), Color(0xFFFFD49F)],
    centerEmoji: 'assets/icons/happy.png',
  ),
  MoodSegment(
    name: 'Calm',
    colors: [Color(0xFF6FD9C5), Color(0xFFA4E7D3)],
    centerEmoji: 'assets/icons/calm.png',
  ),
  MoodSegment(
    name: 'Content',
    colors: [Color(0xFFC1B6FF), Color(0xFFE2D6FF)],
    centerEmoji: 'assets/icons/content.png',
  ),
  MoodSegment(
    name: 'Peaceful',
    colors: [Color(0xFFFF8DB6), Color(0xFFFFB2C6)],
    centerEmoji: 'assets/icons/peaceful.png',
  ),
];
