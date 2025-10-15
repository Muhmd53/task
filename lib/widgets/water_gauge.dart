// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';
import 'package:task/theme/colors.dart';

class WaterLevelGauge extends StatelessWidget {
  const WaterLevelGauge({
    super.key,
    required this.liters,
    this.maxLiters = 2.0,
    this.onChanged,
  });

  final double liters;
  final double maxLiters;
  final ValueChanged<double>? onChanged;

  Color get _blue => blue;

  @override
  Widget build(BuildContext context) {
    final value = liters.clamp(0, maxLiters);
    final ml = (value * 1000).round();

    return SizedBox(
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('2 L',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                  )),
              Text('0 L',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                  )),
            ],
          ),
          SizedBox(
            width: 7.5.w,
          ),
          SfLinearGauge(
            minimum: 0,
            maximum: maxLiters,
            showTicks: false,
            showLabels: false,
            orientation: LinearGaugeOrientation.vertical,
            axisTrackStyle: const LinearAxisTrackStyle(thickness: 0),
            markerPointers: [
              ..._minorTickPills(),
              ..._majorTickPills(),
              _currentValuePill(value.toDouble(), ml, context),
            ],
          ),
        ],
      ),
    );
  }

  List<LinearWidgetPointer> _minorTickPills() {
    final List<LinearWidgetPointer> list = [];
    for (int i = 0; i <= 10; i++) {
      final v = i * (maxLiters / 10);
      final isMajor = (v == 0 || v == 1 || v == 2);
      if (isMajor) continue;
      list.add(
        LinearWidgetPointer(
          value: v,
          position: LinearElementPosition.outside,
          offset: 14,
          child: Container(
            width: 6.w,
            height: 2.h,
            decoration: BoxDecoration(
              color: _blue.withOpacity(0.5),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      );
    }
    return list;
  }

  List<LinearWidgetPointer> _majorTickPills() {
    final majors = <double>[0, maxLiters / 2, maxLiters];
    return majors
        .map(
          (v) => LinearWidgetPointer(
            value: v,
            position: LinearElementPosition.outside,
            offset: 14,
            child: Container(
              width: 10.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: _blue,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        )
        .toList();
  }

  LinearWidgetPointer _currentValuePill(
      double v, int ml, BuildContext context) {
    return LinearWidgetPointer(
      value: v,
      position: LinearElementPosition.cross,
      offset: 14,
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.30,
        child: Row(
          children: [
            Expanded(
              child: Container(
                height: 2.h,
                decoration: BoxDecoration(color: Color(0xFF363638)),
              ),
            ),
            Text(
              '${ml}ml',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
