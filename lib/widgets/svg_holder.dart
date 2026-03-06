import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:th_web/utils/app_colours.dart';

class SvgHolder extends StatelessWidget {
  const SvgHolder({
    super.key,
    required this.icon,
    this.size = 24,
    this.color = AppColours.white,
  });
  final String icon;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      icon,
      height: size.w,
      width: size.w,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
    );
  }
}
