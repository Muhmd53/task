import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:task/controllers/home_controller.dart';

class WeekSection extends StatefulWidget {
  final int weekIndex;
  final int totalWeeksInMonth;
  final DateTime weekStart;
  final DateTime weekEnd;
  final int totalMinutes;
  final Widget Function(DateTime day) dayBuilder;
  final int monthOfContext;

  const WeekSection({
    required this.weekIndex,
    required this.totalWeeksInMonth,
    required this.weekStart,
    required this.weekEnd,
    required this.totalMinutes,
    required this.dayBuilder,
    required this.monthOfContext,
  });

  @override
  State<WeekSection> createState() => WeekSectionState();
}

class WeekSectionState extends State<WeekSection> {
  HomeController homeController = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    final label = 'Week ${widget.weekIndex}/${widget.totalWeeksInMonth}';
    final range = _prettyRange(widget.weekStart, widget.weekEnd);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
          color: const Color(0xFF121212),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label,
                        style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.white)),
                    SizedBox(height: 6.h),
                    Text(range,
                        style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF7A7C90))),
                  ],
                ),
              ),
              Text('Total: ${widget.totalMinutes}min',
                  style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF7A7C90))),
            ],
          ),
        ),
        ...homeController
            .weekDays(widget.weekStart)
            .map((d) => widget.dayBuilder(d)),
      ],
    );
  }

  String _prettyRange(DateTime start, DateTime end) {
    final m1 = _monthName(start.month);
    final m2 = _monthName(end.month);
    if (start.month == end.month) {
      return '$m1 ${start.day}-${end.day}';
    }
    return '$m1 ${start.day} - $m2 ${end.day}';
  }

  String _monthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    return months[month - 1];
  }
}
