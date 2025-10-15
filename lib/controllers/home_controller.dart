import 'package:get/get.dart';

class HomeController extends GetxController {
  Rx<DateTime> selected = DateTime.now().obs;
  DateTime startOfWeek(DateTime d, {int weekStart = DateTime.monday}) {
    final base = DateTime(d.year, d.month, d.day);
    final diff = (base.weekday - weekStart) % 7;
    return base.subtract(Duration(days: diff));
  }

  DateTime endOfWeek(DateTime d, {int weekStart = DateTime.monday}) {
    return startOfWeek(d, weekStart: weekStart).add(const Duration(days: 6));
  }

  int weekOfMonth(DateTime d, {int weekStart = DateTime.monday}) {
    final firstOfMonth = DateTime(d.year, d.month, 1);
    final startOfFirst = startOfWeek(firstOfMonth, weekStart: weekStart);
    final startOfSelected = startOfWeek(d, weekStart: weekStart);
    return (startOfSelected.difference(startOfFirst).inDays ~/ 7) + 1;
  }

  int weeksInMonth(DateTime d, {int weekStart = DateTime.monday}) {
    final firstOfMonth = DateTime(d.year, d.month, 1);
    final lastOfMonth = DateTime(d.year, d.month + 1, 0);
    final startOfFirst = startOfWeek(firstOfMonth, weekStart: weekStart);
    final endOfLast = endOfWeek(lastOfMonth, weekStart: weekStart);
    return (endOfLast.difference(startOfFirst).inDays ~/ 7) + 1;
  }

  List<DateTime> weekDays(DateTime d, {int weekStart = DateTime.monday}) {
    final monday = startOfWeek(d, weekStart: weekStart);
    return List.generate(7, (i) => monday.add(Duration(days: i)));
  }

  String dayOrNight({
    DateTime? now,
    int dayStartHour = 6,
    int nightStartHour = 18,
  }) {
    final t = now ?? DateTime.now(); // local time
    final start = DateTime(t.year, t.month, t.day, dayStartHour);
    final end = DateTime(t.year, t.month, t.day, nightStartHour);
    return (!t.isBefore(start) && t.isBefore(end)) ? 'day' : 'night';
  }
}
