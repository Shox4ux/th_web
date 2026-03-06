import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:th_web/utils/app_colours.dart';

class CustomStroke extends StatelessWidget {
  const CustomStroke({
    super.key,
    this.width = 84,
    this.height = 4,
    this.color = AppColours.primaryBg,
  });
  final double width;
  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(width: 84.w, height: 4.h, color: AppColours.primaryBg);
  }
}
