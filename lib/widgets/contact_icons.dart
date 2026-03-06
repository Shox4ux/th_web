import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:th_web/utils/app_colours.dart';
import 'package:th_web/utils/app_icons.dart';
import 'package:th_web/utils/app_text_styles.dart';
import 'package:th_web/widgets/svg_holder.dart';

class ContactData {
  final String icon;
  final String title;
  final String info;

  ContactData(this.icon, this.info, {required this.title});
}

class ContactIcons extends StatelessWidget {
  ContactIcons({
    super.key,
    this.spacing = 25,
    this.iconBgColor,
    required this.title,
    this.titleColor = AppColours.bodyTxt,
    this.crossAxisAlignment = CrossAxisAlignment.start,
  });
  final String title;
  final Color? titleColor;
  final Color? iconBgColor;
  final double spacing;
  final CrossAxisAlignment crossAxisAlignment;

  final List<String> _socials = [
    AppIcons.tg,
    AppIcons.youtube,
    AppIcons.instagram,
    AppIcons.we,
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: crossAxisAlignment,
      spacing: spacing,
      children: [
        Text(
          title.toUpperCase(),
          style: AppTextStyles.sansBtn.copyWith(
            letterSpacing: 3.5,
            color: titleColor,
          ),
        ),
        Row(
          spacing: 16.w,
          children: [
            for (var i = 0; i < _socials.length; i++)
              _DigIcon(icon: _socials[i], iconBgColor: iconBgColor),
          ],
        ),
      ],
    );
  }
}

class _DigIcon extends StatelessWidget {
  final String icon;
  const _DigIcon({required this.icon, this.iconBgColor});

  final Color? iconBgColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: iconBgColor,
        border: Border.all(
          color: iconBgColor != null
              ? AppColours.white.withValues(alpha: 0.2)
              : AppColours.cardBorder,
        ),
      ),
      child: SvgHolder(
        icon: icon,
        color: iconBgColor != null ? AppColours.white : AppColours.blackBg,
      ),
    );
  }
}
