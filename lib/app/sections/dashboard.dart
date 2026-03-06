import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:th_web/app/home/widget/image_holder.dart';
import 'package:th_web/utils/app_colours.dart';
import 'package:th_web/utils/app_images.dart';
import 'package:th_web/utils/app_text_styles.dart';
import 'package:th_web/widgets/custom_btn.dart';

class DashboardSection extends StatelessWidget {
  DashboardSection({super.key});
  final Map<String, String> info = {
    "1,200+": "Successful\nAdmissions",
    "\$15M+": "Scholarship\nFunds",
    "100%": "Visa Success\nRate",
  };

  final String body1 =
      "Your direct bridge to fully-funded scholarships and \n world-class degree programs at C9 League \n institutions.";
  final String body2 =
      "Premier \n Consulting \n Agency for\n Asia-Pacific\n Education";
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: EdgeInsets.only(top: 40.w),
                padding: EdgeInsets.symmetric(horizontal: 96.w, vertical: 8.h),
                decoration: BoxDecoration(
                  border: Border.all(width: 2.w, color: AppColours.textBorder),
                ),
                child: Text(
                  "Official Education Liaison",
                  style: AppTextStyles.sansBB,
                ),
              ),
              SizedBox(height: 32.h),
              RichText(
                text: TextSpan(
                  text: "Study in ",
                  style: AppTextStyles.merriH1,
                  children: [
                    TextSpan(text: "\nChina.", style: AppTextStyles.sansH1),
                    TextSpan(
                      text: "\nLead \nGlobally.",
                      style: AppTextStyles.merriH1,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 40.h),
              Text(body1, style: AppTextStyles.merriB1),
              SizedBox(height: 40.h),
              Row(
                spacing: 24.w,
                children: [
                  CustomBtn(text: "Application Portal", onPressed: () {}),
                  CustomBtn(
                    text: "Guide for 2024",
                    onPressed: () {},
                    borderColor: AppColours.cardBorder,
                    color: AppColours.white,
                    textColor: AppColours.neutralTxt,
                  ),
                ],
              ),
              SizedBox(height: 40.h),
              Padding(
                padding: EdgeInsets.only(right: 200.w),
                child: Column(
                  spacing: 24.h,
                  children: [
                    Divider(thickness: 2.w, color: AppColours.cardBorder),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        for (var info in info.entries) ...[
                          Column(
                            spacing: 6.h,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(info.key, style: AppTextStyles.merriInfo),
                              Text(info.value, style: AppTextStyles.sansInfo),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Stack(
          children: [
            ImageHolder(image: AppImages.office),
            Positioned(
              bottom: 40.h,
              right: 40.h,
              child: Container(
                padding: EdgeInsets.only(top: 22.h, left: 48.w),
                width: 200.w,
                height: 245.h,
                color: AppColours.primaryBg,
                child: Column(
                  spacing: 16.h,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("#1", style: AppTextStyles.merriNm),
                    Text(body2, style: AppTextStyles.sansBtn),
                  ],
                ),
              ),
            ),
            Positioned.fill(child: Container(color: AppColours.imgCover)),
          ],
        ),
      ],
    );
  }
}
