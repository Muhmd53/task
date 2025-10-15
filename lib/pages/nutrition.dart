import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:task/controllers/home_controller.dart';
import 'package:task/theme/colors.dart';
import 'package:task/widgets/progress_bar.dart';
import 'package:task/widgets/water_gauge.dart';
import 'package:task/widgets/weekdays_widget.dart';

class Nutrition extends StatefulWidget {
  const Nutrition({super.key});

  @override
  State<Nutrition> createState() => _NutritionState();
}

class _NutritionState extends State<Nutrition> {
  late HomeController homeController;
  @override
  void initState() {
    homeController = Get.isRegistered<HomeController>()
        ? Get.find<HomeController>()
        : Get.put(HomeController());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SafeArea(
        child: SizedBox(
          width: double.maxFinite,
          height: double.maxFinite,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 20.h,
              ),
              _getBar(),
              SizedBox(
                height: 25.h,
              ),
              WeekdaysWidget(),
              SizedBox(
                height: 12.5.h,
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 12.5.h,
                      ),
                      _getWorkouts(),
                      SizedBox(
                        height: 17.5.h,
                      ),
                      _getInsights(),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  _getBar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Row(
        children: [
          Image.asset(
            'assets/icons/notification.png',
            width: 24.w,
            fit: BoxFit.fitWidth,
          ),
          SizedBox(
            width: 15.w,
          ),
          Expanded(
            child: GestureDetector(
              onTap: () async {
                final picked = await _showSheetCalendar(
                  context,
                  initialDate: homeController.selected.value,
                );
                if (picked != null) homeController.selected.value = picked;
              },
              child: Container(
                decoration: BoxDecoration(),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/icons/week.png',
                      width: 21.w,
                      fit: BoxFit.fitWidth,
                    ),
                    Text(
                      '  Week ${homeController.weekOfMonth(homeController.selected.value)}/${homeController.weeksInMonth(homeController.selected.value)}  ',
                      style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.white),
                    ),
                    Image.asset(
                      'assets/icons/arrow_down.png',
                      width: 18.w,
                      fit: BoxFit.fitWidth,
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(
            width: 39.w,
          ),
        ],
      ),
    );
  }

  _getWorkouts() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Workouts',
                  style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.white),
                ),
              ),
              Image.asset(
                homeController.dayOrNight(now: DateTime.now()) == 'day'
                    ? 'assets/icons/sun.png'
                    : 'assets/icons/moon.png',
                width: 26.sp,
                fit: BoxFit.fitWidth,
              ),
              SizedBox(
                width: 10.w,
              ),
              Text(
                '9°',
                style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white),
              ),
            ],
          ),
          SizedBox(
            height: 15.h,
          ),
          Container(
            padding: EdgeInsets.all(12.5.sp),
            decoration: BoxDecoration(
              color: dark,
              borderRadius: BorderRadius.circular(8),
              border: Border(
                left: BorderSide(width: 7.5.w, color: turquoise),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${DateFormat('MMMM dd').format(homeController.selected.value)} - 25m - 30m',
                        style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.white),
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Text(
                        'Upper Body',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontSize: 24.sp),
                      )
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward,
                  size: 28.sp,
                  color: Colors.white,
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  _getInsights() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'My Insights',
                  style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.white),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 15.h,
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 150.h,
                  padding: EdgeInsets.all(12.5.sp),
                  decoration: BoxDecoration(
                      color: dark, borderRadius: BorderRadius.circular(8)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: TextSpan(
                          style: const TextStyle(fontFamily: 'Mulish'),
                          children: <TextSpan>[
                            TextSpan(
                              text: '550',
                              style: TextStyle(
                                  fontSize: 40.sp,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600),
                            ),
                            TextSpan(
                              text: ' Calories',
                              style: TextStyle(
                                  fontSize: 18.sp,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 3.5.h,
                      ),
                      RichText(
                        text: TextSpan(
                          style: const TextStyle(fontFamily: 'Mulish'),
                          children: <TextSpan>[
                            TextSpan(
                              text: '1950',
                              style: TextStyle(
                                  fontSize: 14.sp,
                                  color: greyText1,
                                  fontWeight: FontWeight.w500),
                            ),
                            TextSpan(
                              text: ' Remaining',
                              style: TextStyle(
                                  fontSize: 14.sp,
                                  color: greyText1,
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ),
                      Spacer(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '0',
                            style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color: greyText2),
                          ),
                          Text(
                            '2500',
                            style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color: greyText2),
                          ),
                        ],
                      ),
                      GradientProgressBar(
                        value: 0.35,
                        max: 1,
                        height: 8.h,
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(
                width: 15.w,
              ),
              Expanded(
                child: Container(
                  height: 150.h,
                  padding: EdgeInsets.all(12.5.sp),
                  decoration: BoxDecoration(
                      color: dark, borderRadius: BorderRadius.circular(8)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: TextSpan(
                          style: const TextStyle(fontFamily: 'Mulish'),
                          children: <TextSpan>[
                            TextSpan(
                              text: '75',
                              style: TextStyle(
                                  fontSize: 40.sp,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600),
                            ),
                            TextSpan(
                              text: ' kg',
                              style: TextStyle(
                                  fontSize: 18.sp,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 3.5.h,
                      ),
                      Row(
                        children: [
                          Image.asset(
                            'assets/icons/increase.png',
                            width: 22.w,
                            fit: BoxFit.fitWidth,
                          ),
                          RichText(
                            text: TextSpan(
                              style: const TextStyle(fontFamily: 'Mulish'),
                              children: <TextSpan>[
                                TextSpan(
                                  text: '+1.6',
                                  style: TextStyle(
                                      fontSize: 14.sp,
                                      color: greyText1,
                                      fontWeight: FontWeight.w500),
                                ),
                                TextSpan(
                                  text: ' kg',
                                  style: TextStyle(
                                      fontSize: 14.sp,
                                      color: greyText1,
                                      fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Spacer(),
                      Text(
                        'Weight',
                        style: TextStyle(
                            fontSize: 18.sp,
                            color: Colors.white,
                            fontWeight: FontWeight.w700),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 15.h,
          ),
          Column(
            children: [
              Container(
                height: 150.h,
                padding: EdgeInsets.all(12.5.sp),
                decoration: BoxDecoration(
                  color: dark,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(8),
                    topRight: Radius.circular(8),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '0%',
                            style: TextStyle(
                                fontSize: 40.sp,
                                fontWeight: FontWeight.w600,
                                color: blue),
                          ),
                          Spacer(),
                          Text(
                            'Hydration',
                            style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w700,
                                color: Colors.white),
                          ),
                          Text(
                            'Log Now',
                            style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: greyText1),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 10.w,
                    ),
                    Expanded(child: WaterLevelGauge(liters: 1.35))
                  ],
                ),
              ),
              Container(
                width: double.maxFinite,
                padding: EdgeInsets.symmetric(vertical: 10.h),
                decoration: BoxDecoration(
                  color: seaGreen,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(8),
                    bottomRight: Radius.circular(8),
                  ),
                ),
                child: Center(
                  child: Text(
                    '500ml added to water log',
                    style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 15.h,
          ),
        ],
      ),
    );
  }

  Future<DateTime?> _showSheetCalendar(
    BuildContext context, {
    required DateTime initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
  }) {
    final now = DateTime.now();
    return showModalBottomSheet<DateTime>(
      context: context,
      isScrollControlled: true,
      backgroundColor: dark,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        final theme = Theme.of(context);
        return SafeArea(
          top: false,
          child: Padding(
            padding: EdgeInsets.fromLTRB(12.w, 8.h, 12.w, 16.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 76.w,
                  height: 6.h,
                  margin: EdgeInsets.only(bottom: 8.h, top: 4.h),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                Theme(
                  data: theme.copyWith(
                    iconButtonTheme: IconButtonThemeData(
                      style: ButtonStyle(
                        foregroundColor: WidgetStatePropertyAll(Colors.white),
                        iconColor: WidgetStatePropertyAll(Colors.white),
                      ),
                    ),
                    colorScheme: theme.colorScheme.copyWith(
                      onSurface: Colors.white,
                    ),
                    datePickerTheme: DatePickerThemeData(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      weekdayStyle: theme.textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w700, color: Colors.white),
                      dayForegroundColor:
                          WidgetStateProperty.resolveWith((states) {
                        if (states.contains(WidgetState.disabled)) {
                          return Colors.grey;
                        }
                        if (states.contains(WidgetState.selected)) {
                          return Colors.black;
                        }
                        return Colors.white;
                      }),
                      todayForegroundColor:
                          WidgetStateProperty.resolveWith((states) {
                        if (states.contains(WidgetState.selected)) {
                          return Colors.black;
                        }
                        return Colors.white;
                      }),
                      todayBackgroundColor:
                          WidgetStateProperty.resolveWith((states) {
                        if (states.contains(WidgetState.selected)) {
                          return Colors.white;
                        }
                        return Colors.transparent;
                      }),
                      dayBackgroundColor:
                          WidgetStateProperty.resolveWith((states) {
                        if (states.contains(WidgetState.selected)) {
                          return Colors.white;
                        }
                        return Colors.transparent;
                      }),
                      yearForegroundColor:
                          WidgetStateProperty.resolveWith((states) {
                        if (states.contains(WidgetState.disabled)) {
                          return Colors.grey;
                        }
                        if (states.contains(WidgetState.selected)) {
                          return Colors.black;
                        }
                        return Colors.white;
                      }),
                    ),
                  ),
                  child: CalendarDatePicker(
                    initialDate: initialDate,
                    currentDate: now,
                    firstDate: firstDate ?? DateTime(now.year - 50),
                    lastDate: lastDate ?? DateTime(now.year + 50),
                    onDateChanged: (d) => Navigator.pop(ctx, d),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
