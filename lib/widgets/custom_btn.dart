import 'package:flutter/material.dart';
import 'package:th_web/utils/app_colours.dart';
import 'package:th_web/utils/app_text_styles.dart';

class CustomBtn extends StatelessWidget {
  const CustomBtn({
    super.key,
    required this.text,
    required this.onPressed,
    this.textColor = AppColours.white,
    this.size = const Size(280, 64),
    this.radius = 0,
    this.borderColor,
    this.color = AppColours.primaryBg,
  });
  final String text;
  final void Function() onPressed;
  final Color color;
  final Color textColor;
  final Size size;
  final double radius;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        // 1. BG Color & Text Color
        backgroundColor: color,
        foregroundColor: textColor, // This handles the text and icon color
        // 2. Custom Size (Width, Height)
        fixedSize: size,

        // 3. Border Radius
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
          side: BorderSide(color: borderColor ?? color, width: 1),
        ),

        // 5. Shadow (Elevation)
      ),
      child: Text(
        text,
        style: AppTextStyles.sansBtn.copyWith(color: textColor),
      ),
    );
  }
}
