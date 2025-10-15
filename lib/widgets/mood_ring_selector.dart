// ignore_for_file: deprecated_member_use

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:task/models/mood_segments.dart';

class MoodRingSelector extends StatefulWidget {
  final List<MoodSegment> segments;
  final double size;
  final double thickness;
  final int initialIndex;
  final ValueChanged<int>? onChanged;

  const MoodRingSelector({
    super.key,
    required this.segments,
    this.size = 280,
    this.thickness = 26,
    this.initialIndex = 0,
    this.onChanged,
  });

  @override
  State<MoodRingSelector> createState() => _MoodRingSelectorState();
}

class _MoodRingSelectorState extends State<MoodRingSelector>
    with SingleTickerProviderStateMixin {
  late double _angleCW;
  late int _index;

  double? _lastRawRad;
  double _accumCW = 0.0;
  late double _angleCWStart;

  late final AnimationController _ac;
  Animation<double>? _snapAnim;
  double _snapStart = 0.0;

  double get _stepRad => 2 * math.pi / widget.segments.length;

  @override
  void initState() {
    super.initState();
    _index = (widget.initialIndex % widget.segments.length)
        .clamp(0, widget.segments.length - 1);
    _angleCW = _centerRadForIndex(_index);
    _ac = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 280));
  }

  @override
  void dispose() {
    _ac.dispose();
    super.dispose();
  }

  double _normCW(double r) {
    r %= 2 * math.pi;
    return r < 0 ? r + 2 * math.pi : r;
  }

  double _shortestDelta(double from, double to) {
    double d = (to - from) % (2 * math.pi);
    if (d > math.pi) d -= 2 * math.pi;
    if (d <= -math.pi) d += 2 * math.pi;
    return d;
  }

  double _centerRadForIndex(int i) => i * _stepRad + _stepRad / 2;

  int _indexFromAngleCW(double cw) =>
      (_normCW(cw) ~/ _stepRad) % widget.segments.length;

  double _canvasRadFromCW(double cw) => _normCW(cw + math.pi / 2);

  double _unwrapDeltaRaw(double prev, double curr) {
    double d = curr - prev;
    if (d > math.pi) d -= 2 * math.pi;
    if (d < -math.pi) d += 2 * math.pi;
    return d;
  }

  void _beginDrag(Offset center, Offset local) {
    final dx = local.dx - center.dx;
    final dy = local.dy - center.dy;
    _lastRawRad = math.atan2(dy, dx);
    _angleCWStart = _angleCW;
    _accumCW = 0;
    _ac.stop();
  }

  void _updateDrag(Offset center, Offset local) {
    if (_lastRawRad == null) return;

    final dx = local.dx - center.dx;
    final dy = local.dy - center.dy;
    final raw = math.atan2(dy, dx);

    final r = math.sqrt(dx * dx + dy * dy);
    final ringRadius = widget.size / 2 - widget.thickness / 2;
    if (r < ringRadius * 0.35) return;

    final dRaw = _unwrapDeltaRaw(_lastRawRad!, raw);
    _lastRawRad = raw;

    final dir = 1.0;
    _accumCW += dir * dRaw;
    final newCW = _normCW(_angleCWStart + _accumCW);

    final newIndex = _indexFromAngleCW(newCW);
    final indexChanged = newIndex != _index;

    setState(() {
      _angleCW = newCW;
      if (indexChanged) {
        _index = newIndex;
        widget.onChanged?.call(_index);
      }
    });
  }

  void _endDrag() {
    final target = _centerRadForIndex(_indexFromAngleCW(_angleCW));
    final delta = _shortestDelta(_angleCW, target);
    _snapStart = _angleCW;

    _snapAnim = Tween<double>(begin: 0, end: delta).animate(
      CurvedAnimation(parent: _ac, curve: Curves.easeOutCubic),
    )..addListener(() {
        setState(() => _angleCW = _normCW(_snapStart + _snapAnim!.value));
      });
    _ac.forward(from: 0);
    _lastRawRad = null;
  }

  @override
  Widget build(BuildContext context) {
    final size = widget.size;
    final knobSize = 56.0;
    final ringRadius = size / 2 - widget.thickness / 2;

    final thetaCanvas = _canvasRadFromCW(_angleCW);
    final center = Offset(size / 2, size / 2);
    final knobCenter = Offset(
      center.dx + ringRadius * math.cos(thetaCanvas),
      center.dy + ringRadius * math.sin(thetaCanvas),
    );

    return GestureDetector(
      onPanStart: (d) => _beginDrag(center, d.localPosition),
      onPanUpdate: (d) => _updateDrag(center, d.localPosition),
      onPanEnd: (_) => _endDrag(),
      child: SizedBox(
        height: size,
        width: size,
        child: Stack(
          children: [
            CustomPaint(
              size: Size.square(size),
              painter: _RingPainter(
                segments: widget.segments,
                thickness: widget.thickness,
                selectedIndex: _index,
              ),
            ),
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: SizedBox(
                  width: size * 0.35,
                  height: size * 0.35,
                  child: Image.asset(
                    widget.segments[_index].centerEmoji,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),
            Positioned(
              left: knobCenter.dx - knobSize / 2,
              top: knobCenter.dy - knobSize / 2,
              child: IgnorePointer(
                child: Container(
                  height: knobSize,
                  width: knobSize,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 4),
                    boxShadow: const [
                      BoxShadow(
                        blurRadius: 16,
                        offset: Offset(0, 6),
                        color: Color(0x33000000),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final List<MoodSegment> segments;
  final double thickness;
  final int selectedIndex;

  _RingPainter({
    required this.segments,
    required this.thickness,
    required this.selectedIndex,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2 - thickness / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final bg = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = thickness
      ..color = const Color(0x11000000);
    canvas.drawArc(rect, 0, math.pi * 2, false, bg);

    final gapRad = 4 * math.pi / 180;
    final step = 2 * math.pi / segments.length;

    for (int i = 0; i < segments.length; i++) {
      final start = -math.pi / 2 + i * step + gapRad / 2;
      final sweep = step - gapRad;

      final shader = SweepGradient(
        startAngle: start,
        endAngle: start + sweep,
        colors: segments[i].colors,
        stops: const [0.0, 1.0],
      ).createShader(rect);

      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = thickness
        ..shader = shader;

      canvas.drawArc(rect, start, sweep, false, paint);

      final sepPaint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = Colors.white.withOpacity(0.14);
      final sepStart = -math.pi / 2 + i * step;
      canvas.drawArc(rect, sepStart - 0.0001, 0.0002, false, sepPaint);
    }

    final highlight = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = thickness + 2
      ..color = Colors.white.withOpacity(0.08);
    final startSel = -math.pi / 2 + selectedIndex * step + gapRad / 2;
    canvas.drawArc(rect, startSel, step - gapRad, false, highlight);
  }

  @override
  bool shouldRepaint(covariant _RingPainter old) =>
      old.selectedIndex != selectedIndex ||
      old.segments != segments ||
      old.thickness != thickness;
}
