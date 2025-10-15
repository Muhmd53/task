// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:task/controllers/home_controller.dart';
import 'package:task/data/workout_event.dart';
import 'package:task/theme/colors.dart';
import 'package:task/widgets/week_section.dart';

HomeController homeController = Get.find<HomeController>();

class _DragPayload {
  final WorkoutEvent event;
  final DateTime fromDay;

  _DragPayload(this.event, this.fromDay);
}

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  final DateTime selectedMonth = DateTime.now(); // e.g., DateTime(2024, 12);

  late Map<DateTime, List<WorkoutEvent>> _eventsByDay;

  @override
  void initState() {
    super.initState();
    _eventsByDay = _seedSampleData();
  }

  Map<DateTime, List<WorkoutEvent>> _seedSampleData() {
    final today = DateTime(selectedMonth.year, selectedMonth.month, 8);
    final mon = homeController.startOfWeek(today);
    final thu = mon.add(const Duration(days: 3));

    return {
      _dayKey(mon): [
        WorkoutEvent(
          id: 'arm_blaster',
          title: 'Arm Blaster',
          tag: 'Arms Workout',
          tagIcon: Icons.fitness_center,
          tagColor: const Color(0xFF1FAA8E),
          minutes: 30,
          meta: '25m - 30m',
        ),
      ],
      _dayKey(thu): [
        WorkoutEvent(
          id: 'leg_day_blitz',
          title: 'Leg Day Blitz',
          tag: 'Leg Workout',
          tagIcon: Icons.directions_run,
          tagColor: const Color(0xFF4C63FF),
          minutes: 30,
          meta: '25m - 30m',
        ),
      ],
      // Next week sample
      _dayKey(mon.add(const Duration(days: 11))): [
        WorkoutEvent(
          id: 'desc_hi_reps',
          title: 'Descending Hi Reps',
          tag: 'Intervals',
          tagIcon: Icons.timeline,
          tagColor: const Color(0xFF9EA3B0),
          minutes: 60,
          meta: '6km',
        ),
      ],
    };
  }

  DateTime _dayKey(DateTime d) => DateTime(d.year, d.month, d.day);
  List<WorkoutEvent> _getEvents(DateTime d) =>
      _eventsByDay[_dayKey(d)] ?? <WorkoutEvent>[];

  void _moveEvent(
      {required WorkoutEvent event,
      required DateTime from,
      required DateTime to}) {
    final fk = _dayKey(from);
    final tk = _dayKey(to);

    setState(() {
      final fromList = _eventsByDay[fk] ?? [];
      fromList.removeWhere((e) => e.id == event.id);
      if (fromList.isEmpty) {
        _eventsByDay.remove(fk);
      } else {
        _eventsByDay[fk] = fromList;
      }

      final toList = _eventsByDay[tk] ?? [];
      toList.add(event);
      _eventsByDay[tk] = toList;
    });
  }

  @override
  Widget build(BuildContext context) {
    final monthWeeks = homeController.weeksInMonth(selectedMonth);
    final firstOfMonth = DateTime(selectedMonth.year, selectedMonth.month, 1);
    final startOfFirst = homeController.startOfWeek(firstOfMonth);

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          backgroundColor: const Color(0xFF0B0B0F),
          titleSpacing: 20,
          toolbarHeight: 64,
          title: Text('Training Calendar',
              style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w400,
                  color: Colors.white)),
          actions: [
            TextButton(
              onPressed: () {},
              child: Text('Save',
                  style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                      color: Colors.white)),
            ),
            const SizedBox(width: 8),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1),
            child: Container(height: 2.h, color: Color(0xFF4855DF)),
          ),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, i) {
              final weekStart = startOfFirst.add(Duration(days: 7 * i));
              final weekEnd = weekStart.add(const Duration(days: 6));
              final headerIndex = i + 1;

              final totalMinutes = homeController.weekDays(weekStart).fold<int>(
                    0,
                    (sum, d) =>
                        sum +
                        _getEvents(d).fold<int>(0, (s, e) => s + e.minutes),
                  );

              return WeekSection(
                weekIndex: headerIndex,
                totalWeeksInMonth: monthWeeks,
                weekStart: weekStart,
                weekEnd: weekEnd,
                totalMinutes: totalMinutes,
                dayBuilder: (day) => _DayRow(
                  day: day,
                  events: _getEvents(day),
                  onDrop: (payload) => _moveEvent(
                      event: payload.event, from: payload.fromDay, to: day),
                ),
                monthOfContext: selectedMonth.month,
              );
            },
            childCount: monthWeeks,
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: 24.h)),
      ],
    );
  }
}

class _DayRow extends StatefulWidget {
  final DateTime day;
  final List<WorkoutEvent> events;
  final void Function(_DragPayload payload) onDrop;

  const _DayRow(
      {required this.day, required this.events, required this.onDrop});

  @override
  State<_DayRow> createState() => _DayRowState();
}

class _DayRowState extends State<_DayRow> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final dayName = _weekdayShort(widget.day.weekday);
    final dateNum = widget.day.day.toString();

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: [
          SizedBox(height: 10.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 56.w,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(dayName,
                        style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF5D607C))),
                    const SizedBox(height: 8),
                    Text(dateNum,
                        style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF5D607C))),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: DragTarget<_DragPayload>(
                  onWillAccept: (_) {
                    setState(() => _hovering = true);
                    return true;
                  },
                  onLeave: (_) => setState(() => _hovering = false),
                  onAccept: (payload) {
                    setState(() => _hovering = false);
                    widget.onDrop(payload);
                  },
                  builder: (context, candidate, rejected) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 120),
                      padding: EdgeInsets.symmetric(vertical: 6.h),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _hovering
                              ? const Color(0xFF22B6A8)
                              : const Color(0xFF1C1F27),
                          width: _hovering ? 2 : 1,
                        ),
                      ),
                      child: widget.events.isEmpty
                          ? _EmptySlot()
                          : Column(
                              children: widget.events
                                  .map((e) => Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 6, horizontal: 6),
                                        child: _DraggableEventCard(
                                            event: e, fromDay: widget.day),
                                      ))
                                  .toList(),
                            ),
                    );
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Divider(color: Color(0xFF161821), height: 1),
        ],
      ),
    );
  }
}

class _EmptySlot extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64.h,
    );
  }
}

class _DraggableEventCard extends StatelessWidget {
  final WorkoutEvent event;
  final DateTime fromDay;

  const _DraggableEventCard({required this.event, required this.fromDay});

  @override
  Widget build(BuildContext context) {
    final card = Container(
      height: 69.h,
      decoration: BoxDecoration(
        color: dark,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            width: 8.w,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(14),
                bottomLeft: Radius.circular(14),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 7.5.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 10.w, vertical: 4.h),
                        decoration: BoxDecoration(
                          color: event.tagColor.withOpacity(0.16),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                              color: event.tagColor.withOpacity(0.6)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(event.tagIcon,
                                size: 14.sp, color: event.tagColor),
                            SizedBox(width: 6.w),
                            Text(event.tag,
                                style: TextStyle(
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.w600,
                                    color: event.tagColor)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Text(event.title,
                      style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.white)),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 7.5.h),
            child: Text(event.meta,
                style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: Colors.white)),
          ),
        ],
      ),
    );

    return LongPressDraggable<_DragPayload>(
      data: _DragPayload(event, fromDay),
      feedback: Material(
        color: Colors.transparent,
        child: Opacity(opacity: 0.9, child: SizedBox(width: 320, child: card)),
      ),
      childWhenDragging: Opacity(opacity: 0.35, child: card),
      dragAnchorStrategy: childDragAnchorStrategy,
      child: card,
    );
  }
}

String _weekdayShort(int weekday) {
  const names = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  return names[(weekday - 1) % 7];
}
