import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:th_web/utils/app_colours.dart';
import 'package:th_web/utils/app_icons.dart';
import 'package:th_web/utils/app_text_styles.dart';
import 'package:th_web/widgets/svg_holder.dart';

class LogoRow extends StatelessWidget {
  const LogoRow({super.key, this.fontSize, this.iconSize = 32.0});
  final double? fontSize;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 12.w,
      children: [
        Container(
          padding: EdgeInsets.all(5.w),
          height: iconSize.h,
          width: iconSize.w,
          decoration: BoxDecoration(
            color: AppColours.primaryBg,
            borderRadius: BorderRadius.circular(6.r),
          ),
          child: SvgHolder(icon: AppIcons.study),
        ),
        Text(
          "TH CONSULTING",
          style: AppTextStyles.merriAB.copyWith(fontSize: fontSize),
        ),
      ],
    );
  }
}
