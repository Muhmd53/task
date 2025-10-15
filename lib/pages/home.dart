import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task/pages/mood.dart';
import 'package:task/pages/nutrition.dart';
import 'package:task/pages/plan.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _index = 0;
  List pages = [Nutrition(), CalendarPage(), MoodPage(), Container()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: pages[_index],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: Colors.grey.shade300),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _index,
          backgroundColor: Colors.black,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.grey.shade600,
          type: BottomNavigationBarType.fixed,
          onTap: (i) => setState(() => _index = i),
          items: [
            BottomNavigationBarItem(
                icon: Image.asset(
                  'assets/icons/nutrition.png',
                  width: 26.w,
                  fit: BoxFit.fitWidth,
                  color: _index == 0 ? Colors.white : Colors.grey.shade600,
                ),
                label: 'Nutrition'),
            BottomNavigationBarItem(
                icon: Image.asset(
                  'assets/icons/plan.png',
                  width: 26.w,
                  fit: BoxFit.fitWidth,
                  color: _index == 1 ? Colors.white : Colors.grey.shade600,
                ),
                label: 'Plan'),
            BottomNavigationBarItem(
                icon: Image.asset(
                  'assets/icons/mood.png',
                  width: 26.w,
                  fit: BoxFit.fitWidth,
                  color: _index == 2 ? Colors.white : Colors.grey.shade600,
                ),
                label: 'Mood'),
            BottomNavigationBarItem(
                icon: Image.asset(
                  'assets/icons/profile.png',
                  width: 26.w,
                  fit: BoxFit.fitWidth,
                  color: _index == 3 ? Colors.white : Colors.grey.shade600,
                ),
                label: 'Profile'),
          ],
        ),
      ),
    );
  }
}
