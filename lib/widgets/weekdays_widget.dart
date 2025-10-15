// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:task/controllers/home_controller.dart';
import 'package:task/theme/colors.dart';

class WeekdaysWidget extends StatefulWidget {
  const WeekdaysWidget({super.key});

  @override
  State<WeekdaysWidget> createState() => _WeekdaysWidgetState();
}

class _WeekdaysWidgetState extends State<WeekdaysWidget> {
  HomeController homeController = Get.find<HomeController>();
  @override
  Widget build(BuildContext context) {
    return Obx(() => Container(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DateFormat('EEEE, dd MMM yyyy')
                    .format(homeController.selected.value),
                style: TextStyle(
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white),
              ),
              SizedBox(
                height: 15.h,
              ),
              WeekStrip(
                days: homeController.weekDays(homeController.selected.value),
                selected: homeController.selected.value,
                onChanged: (d) => homeController.selected.value = d,
              )
            ],
          ),
        ));
  }
}

class WeekStrip extends StatelessWidget {
  const WeekStrip({
    super.key,
    required this.days,
    required this.selected,
    this.onChanged,
  });

  final List<DateTime> days;
  final DateTime selected;
  final ValueChanged<DateTime>? onChanged;

  static String _labelForWeekday(int weekday) {
    switch (weekday) {
      case DateTime.monday:
        return 'M';
      case DateTime.tuesday:
        return 'T';
      case DateTime.wednesday:
        return 'W';
      case DateTime.thursday:
        return 'T';
      case DateTime.friday:
        return 'F';
      case DateTime.saturday:
        return 'S';
      case DateTime.sunday:
        return 'S';
      default:
        return '';
    }
  }

  static bool _sameDate(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: days
                .map(
                  (d) => Expanded(
                    child: Center(
                      child: Text(
                        _labelForWeekday(d.weekday),
                        style: TextStyle(
                          fontSize: 12.sp,
                          letterSpacing: 1.0,
                          color: Colors.white.withOpacity(0.9),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          SizedBox(height: 10.sp),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: days
                .map((d) => Expanded(
                      child: _DayCircle(
                        date: d,
                        selected: _sameDate(d, selected),
                        onTap: () => onChanged?.call(d),
                        circleSize: 38.sp,
                        activeColor: Colors.green,
                        fillColor: dark,
                        textColor: Colors.white,
                        dotGap: 10.sp * 0.6,
                      ),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _DayCircle extends StatelessWidget {
  const _DayCircle({
    required this.date,
    required this.selected,
    required this.onTap,
    required this.circleSize,
    required this.activeColor,
    required this.fillColor,
    required this.textColor,
    required this.dotGap,
  });

  final DateTime date;
  final bool selected;
  final VoidCallback onTap;
  final double circleSize;
  final Color activeColor;
  final Color fillColor;
  final Color textColor;
  final double dotGap;

  @override
  Widget build(BuildContext context) {
    final circle = Container(
      width: circleSize,
      height: circleSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? Colors.transparent : fillColor,
        border: selected ? Border.all(color: activeColor, width: 2.sp) : null,
      ),
      child: Text(
        '${date.day}',
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );

    final dot = AnimatedOpacity(
      duration: const Duration(milliseconds: 180),
      opacity: selected ? 1 : 0,
      child: Padding(
        padding: EdgeInsets.only(top: dotGap),
        child: Container(
          width: 8.w,
          height: 8.h,
          decoration: BoxDecoration(
            color: activeColor,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [circle, dot],
      ),
    );
  }
}
