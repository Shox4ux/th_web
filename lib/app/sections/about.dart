import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:th_web/utils/app_colours.dart';
import 'package:th_web/utils/app_images.dart';
import 'package:th_web/utils/app_text_styles.dart';
import 'package:th_web/widgets/custom_stoke.dart';

const String serviceBody = """
TH Consulting bridges the gap between ambition and opportunity. We provide strategic entry into China's most prestigious academic institutions through direct university partnerships.""";

List<String> services = [
  "Exclusive placement at C9 League (China's Ivy League) Universities",
  "Dedicated support for CSC, Provincial, and Belt & Road Scholarships",
  "Intensive HSK Preparation & Cultural immersion bootcamps",
  "Comprehensive post-admission relocation & networking support",
];

const String imgTxt = "Redefining\nboundaries\nof global\nacademic\nexchange.";

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(spacing: 100.w, children: [_ImagedColumn(), _TextedColumn()]);
  }
}

class _TextedColumn extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 130.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomStroke(),
          SizedBox(height: 35.h),
          Text("Elite Educational\n Strategy", style: AppTextStyles.sectionTtl),
          SizedBox(height: 24.h),
          SizedBox(
            width: 420.w,
            child: Text(serviceBody, style: AppTextStyles.sansB2, maxLines: 6),
          ),
          SizedBox(height: 86.h),
          for (var i = 0; i < services.length; i++) ...[
            Row(
              spacing: 14.w,
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColours.primaryBg, width: 2),
                  ),
                  width: 24.w,
                  height: 24.w,
                  child: Container(
                    color: AppColours.primaryBg,
                    width: 8.w,
                    height: 8.w,
                  ),
                ),
                SizedBox(
                  width: 380.w,
                  child: Text(
                    services[i],
                    style: AppTextStyles.sansB3,
                    maxLines: 4,
                  ),
                ),
              ],
            ),
            SizedBox(height: 36.h),
          ],
        ],
      ),
    );
  }
}

class _ImagedColumn extends StatelessWidget {
  const _ImagedColumn();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 200.w),

      child: Column(
        children: [
          Row(
            spacing: 15.w,
            children: [
              Container(
                decoration: BoxDecoration(
                  border: Border.all(width: 1.w, color: AppColours.imgBorder),
                ),
                width: 320.w,
                height: 620.h,
                child: Image.asset(AppImages.team, fit: BoxFit.cover),
              ),
              Column(
                spacing: 16.h,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1.w,
                        color: AppColours.imgBorder,
                      ),
                    ),
                    width: 220.w,
                    height: 312.h,
                    child: Image.asset(AppImages.lib, fit: BoxFit.cover),
                  ),
                  Container(
                    width: 220.w,
                    height: 292.h,
                    padding: EdgeInsets.only(top: 60.h, left: 40.w),
                    decoration: BoxDecoration(color: AppColours.primaryBg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 16.h,
                      children: [
                        Text("Visionary", style: AppTextStyles.merriImgTtl),
                        Text(imgTxt.toUpperCase(), style: AppTextStyles.imgTxt),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
