import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:th_web/utils/app_colours.dart';

class SectionBase extends StatelessWidget {
  const SectionBase({
    super.key,
    this.scrollKey,
    this.bgColor = AppColours.white,
    required this.child,
    this.height,
    this.verticalPadding,
  });
  final GlobalKey? scrollKey;
  final Color bgColor;
  final Widget child;
  final double? height;
  final double? verticalPadding;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: scrollKey,
      padding: EdgeInsetsGeometry.symmetric(
        horizontal: 180.w,
        vertical: verticalPadding ?? 0,
      ),
      color: bgColor,
      height: height ?? MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      child: child,
    );
  }
}
