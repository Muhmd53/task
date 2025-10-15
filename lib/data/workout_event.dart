import 'package:flutter/material.dart';

class WorkoutEvent {
  final String id;
  final String title;
  final String tag;
  final IconData tagIcon;
  final Color tagColor;
  final int minutes;
  final String meta;

  const WorkoutEvent({
    required this.id,
    required this.title,
    required this.tag,
    required this.tagIcon,
    required this.tagColor,
    required this.minutes,
    required this.meta,
  });
}
