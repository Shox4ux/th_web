import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:th_web/utils/app_colours.dart';
import 'package:th_web/utils/app_icons.dart';
import 'package:th_web/utils/app_text_styles.dart';
import 'package:th_web/widgets/custom_stoke.dart';
import 'package:th_web/widgets/svg_holder.dart';

class ServiceData {
  final String icon;
  final String title;
  final String body;

  ServiceData(this.icon, this.title, this.body);
}

class ServicesSection extends StatelessWidget {
  ServicesSection({super.key});

  final List<ServiceData> services = [
    ServiceData(
      AppIcons.globe,
      "Strategic Roadmapping",
      "Tailored academic career planning. We align your profile with the perfect city, university, and funding opportunity.",
    ),
    ServiceData(
      AppIcons.book,
      "Profile Optimization",
      "Precision-engineered application dossiers. We refine essays, portfolios, and research proposals for max impact.",
    ),
    ServiceData(
      AppIcons.award,
      "Funding Procurement",
      "Navigating the complex landscape of Chinese government funding to secure full tuition, housing, and stipends.",
    ),
  ];

  final String title = "Global Services";
  final String sectionTxt =
      "End-to-end consulting built for high-achieving students who demand excellence, precision, and reliable results.";

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomStroke(),
            SizedBox(height: 34.h),
            Text(title, style: AppTextStyles.sectionTtl),
            SizedBox(height: 24.h),
            SizedBox(
              width: 700.w,
              child: Text(
                sectionTxt,
                style: AppTextStyles.sansB2,
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 80.h),
            Row(
              spacing: 47.w,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                for (var service in services) ...[
                  ServiceCard(
                    title: service.title,
                    body: service.body,
                    icon: service.icon,
                  ),
                ],
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class ServiceCard extends StatelessWidget {
  const ServiceCard({
    super.key,
    this.title = "",
    this.body = "",
    this.icon = "",
  });
  final String title;
  final String body;
  final String icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350.w,
      height: 470.h,
      padding: EdgeInsets.only(
        top: 49.h,
        bottom: 49.h,
        left: 52.w,
        right: 52.w,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: AppColours.primaryBg, width: 4.w),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                color: AppColours.primaryBg.withValues(alpha: 0.1),
                height: 56.w,
                width: 56.w,
                padding: const EdgeInsets.all(14),
                child: SvgHolder(icon: icon, color: AppColours.primaryBg),
              ),
              SizedBox(height: 32.h),
              Text(title, style: AppTextStyles.merriH2),
              SizedBox(height: 16),
              Text(body, style: AppTextStyles.sans14W400),
            ],
          ),
          Row(
            spacing: 8.w,
            children: [
              Text(
                "View Details".toUpperCase(),
                style: AppTextStyles.sans14Red,
              ),
              SvgHolder(icon: AppIcons.arrow, color: AppColours.primaryBg),
            ],
          ),
        ],
      ),
    );
  }
}
