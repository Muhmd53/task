// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task/pages/home.dart';
import 'package:task/theme/colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(411.4, 867.4),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, child) {
          return MaterialApp(
            title: 'Task',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              fontFamily: 'Mulish',
              primarySwatch: theme,
              colorScheme: ColorScheme.fromSeed(seedColor: theme.shade900),
              useMaterial3: true,
            ),
            home: MediaQuery(
              data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
              child: Home(),
            ),
          );
        });
  }
}
