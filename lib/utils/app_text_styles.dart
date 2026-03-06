import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:th_web/utils/app_colours.dart';

abstract class AppTextStyles {
  static TextStyle merriH1 = TextStyle(
    fontFamily: 'Merriweather',
    height: 1,
    color: AppColours.neutralTxt,
    fontSize: 96.sp,
    fontWeight: FontWeight.w700,
  );

  static TextStyle merriNm = TextStyle(
    fontFamily: 'Merriweather',
    height: 1,
    color: AppColours.white,
    fontSize: 72.sp,
    fontWeight: FontWeight.w700,
  );
  static TextStyle merriInfo = TextStyle(
    fontFamily: 'Merriweather',
    color: AppColours.neutralTxt,
    fontSize: 30.sp,
    fontWeight: FontWeight.w700,
  );
  static TextStyle sectionTtl = TextStyle(
    fontFamily: 'Merriweather',
    color: AppColours.neutralTxt,
    fontSize: 48.sp,
    height: 1,
    fontWeight: FontWeight.w700,
  );
  static TextStyle merriH2 = TextStyle(
    fontFamily: 'Merriweather',
    color: AppColours.neutralTxt,
    fontSize: 24.sp,
    fontWeight: FontWeight.w700,
  );

  static TextStyle merriImgTtl = TextStyle(
    fontFamily: 'Merriweather',
    color: AppColours.white,
    fontSize: 36.sp,
    fontWeight: FontWeight.w700,
  );

  static TextStyle merriPerc = TextStyle(
    fontFamily: 'Merriweather',
    color: AppColours.white,
    fontSize: 72.sp,
    fontWeight: FontWeight.w700,
  );
  static TextStyle merriB1 = TextStyle(
    fontFamily: 'Merriweather',
    color: AppColours.neutralTxt,
    fontSize: 20.sp,
    fontWeight: FontWeight.w400,
  );
  static TextStyle merriAB = TextStyle(
    fontFamily: 'Merriweather',
    color: AppColours.primaryBg,
    fontSize: 20.sp,
    fontWeight: FontWeight.w700,
  );

  static TextStyle merriPartTtl = TextStyle(
    fontFamily: 'Merriweather',
    color: AppColours.bodyTxt,
    wordSpacing: 6,
    letterSpacing: 4,
    fontSize: 12.sp,

    fontWeight: FontWeight.w700,
  );

  static TextStyle sansH1 = TextStyle(
    fontFamily: 'Open Sans',
    color: AppColours.primaryBg,
    height: 1,
    fontSize: 96.sp,
    fontStyle: FontStyle.italic,
    fontWeight: FontWeight.w500,
  );

  static TextStyle sansB1 = TextStyle(
    fontFamily: 'Open Sans',
    color: AppColours.neutralTxt,
    fontSize: 20.sp,
    fontWeight: FontWeight.w400,
  );

  static TextStyle sansB2 = TextStyle(
    fontFamily: 'Open Sans',
    color: AppColours.neutralTxt,
    fontSize: 18.sp,
    overflow: TextOverflow.visible,
    fontWeight: FontWeight.w400,
  );

  static TextStyle sansB3 = TextStyle(
    fontFamily: 'Open Sans',
    color: AppColours.neutralTxt,
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
  );
  static TextStyle sansBB = TextStyle(
    fontFamily: 'Open Sans',
    color: AppColours.primaryBg,
    fontSize: 16.sp,
    fontWeight: FontWeight.w700,
  );
  static TextStyle sansAB = TextStyle(
    fontFamily: 'Open Sans',
    color: AppColours.neutralTxt,
    fontSize: 14.sp,
    fontWeight: FontWeight.w700,
  );
  static TextStyle sans14Red = TextStyle(
    fontFamily: 'Open Sans',
    color: AppColours.primaryBg,
    fontSize: 14.sp,
    fontWeight: FontWeight.w700,
  );

  static TextStyle sans14W400 = TextStyle(
    fontFamily: 'Open Sans',
    color: AppColours.neutralTxt,
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
  );

  static TextStyle imgTxt = TextStyle(
    fontFamily: 'Open Sans',
    color: AppColours.white,
    fontSize: 14.sp,
    fontWeight: FontWeight.w700,
  );
  static TextStyle sansBtn = TextStyle(
    fontFamily: 'Open Sans',
    color: AppColours.white,
    fontSize: 12.sp,
    fontWeight: FontWeight.w700,
  );
  static TextStyle sansInfo = TextStyle(
    fontFamily: 'Open Sans',
    color: AppColours.bodyTxt,
    fontSize: 12.sp,
    fontWeight: FontWeight.w700,
  );
}
