import 'package:flutter/material.dart';

class GradientProgressBar extends StatelessWidget {
  final double value;
  final double min;
  final double max;
  final double height;
  final Color trackColor;
  final List<Color> gradientColors;
  final List<double>? gradientStops;
  final bool animate;
  final Duration animationDuration;

  const GradientProgressBar({
    super.key,
    required this.value,
    this.min = 0,
    required this.max,
    this.height = 12,
    this.trackColor = const Color(0xFF464646),
    this.gradientColors = const [Color(0xFF32AAB7), Colors.green],
    this.gradientStops,
    this.animate = true,
    this.animationDuration = const Duration(milliseconds: 500),
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final clamped = ((value - min) / (max - min)).clamp(0.0, 1.0);
        final fillWidth = constraints.maxWidth * clamped;
        final radius = Radius.circular(height / 2);

        final fill = Container(
          width: fillWidth,
          height: height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: gradientColors,
              stops: gradientStops,
            ),
            borderRadius: BorderRadius.all(radius),
          ),
        );

        return ClipRRect(
          borderRadius: BorderRadius.all(radius),
          child: Stack(
            children: [
              Container(
                height: height,
                width: constraints.maxWidth,
                decoration: BoxDecoration(
                  color: trackColor,
                  borderRadius: BorderRadius.all(radius),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: animate
                    ? AnimatedContainer(
                        duration: animationDuration,
                        curve: Curves.easeOutCubic,
                        width: fillWidth,
                        height: height,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: gradientColors,
                            stops: gradientStops,
                          ),
                          borderRadius: BorderRadius.all(radius),
                        ),
                      )
                    : fill,
              ),
            ],
          ),
        );
      },
    );
  }
}
