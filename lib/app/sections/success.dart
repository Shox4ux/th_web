// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:th_web/utils/app_colours.dart';
import 'package:th_web/utils/app_images.dart';
import 'package:th_web/utils/app_text_styles.dart';
import 'package:th_web/widgets/custom_stoke.dart';

class StoryData {
  String story;
  String author;
  String location;
  String img;
  StoryData({
    required this.story,
    required this.author,
    required this.location,
    required this.img,
  });
}

class SuccessSection extends StatelessWidget {
  SuccessSection({super.key});

  final List<StoryData> _stories = [
    StoryData(
      story:
          "\"The strategic review process was rigorous. TH Consulting helped me craft a research proposal that resonated with the Dean's vision. Now I'm researching AI in Beijing on a full fellowship.\"",
      author: "Adrian Kozlov",
      location: "Tsinghua University, CS",
      img: AppImages.pro1,
    ),
    StoryData(
      story:
          "\"Transitioning from Spain to China felt daunting until I found TH. Their cultural preparation and HSK support were as valuable as the application assistance. A truly holistic service.\"",
      author: "Elena Sanchez",
      location: "Peking University, Econ",
      img: AppImages.pro2,
    ),
    StoryData(
      story:
          "\"Transitioning from Spain to China felt daunting until I found TH. Their cultural preparation and HSK support were as valuable as the application assistance. A truly holistic service.\"",
      author: "Elena Sanchez",
      location: "Peking University, Econ",
      img: AppImages.pro2,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 140.w,
      children: [
        _InfoCard(),
        Expanded(
          child: GridView.builder(
            itemCount: _stories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 32,
              childAspectRatio: 0.75,
            ),
            itemBuilder: (_, i) {
              return _StoryCard(data: _stories[i], isOdd: i % 2 == 0);
            },
          ),
        ),
      ],
    );
  }
}

class _StoryCard extends StatelessWidget {
  const _StoryCard({required this.data, this.isOdd = false});

  final StoryData data;
  final bool isOdd;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 560.h,
      margin: isOdd
          ? EdgeInsets.only(bottom: 50.h)
          : EdgeInsets.only(top: 50.h),
      padding: EdgeInsets.only(
        top: 50.h,
        left: 30.w,
        bottom: 50.h,
        right: 30.w,
      ),
      decoration: BoxDecoration(
        border: Border.all(width: 1.w, color: AppColours.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 260.w,
            child: Text(
              data.story,
              style: AppTextStyles.merriB1.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Row(
            children: [
              CircleAvatar(
                radius: 26.r,
                child: Image.asset(data.img, fit: BoxFit.cover),
              ),
              SizedBox(width: 20.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.author,
                    style: AppTextStyles.merriAB.copyWith(
                      color: AppColours.neutralTxt,
                    ),
                  ),
                  Text(
                    data.location.toUpperCase(),
                    style: AppTextStyles.sansAB.copyWith(
                      color: AppColours.primaryBg,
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

class _InfoCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomStroke(),
            SizedBox(height: 34.h),
            Text("Success\nStories", style: AppTextStyles.sectionTtl),
            SizedBox(height: 24.h),
            SizedBox(
              width: 280.w,
              child: Text(
                "Hear from our global cohort of scholars who are now excelling in China's innovation hubs.",
                style: AppTextStyles.sansB2,
              ),
            ),
          ],
        ),
        SizedBox(height: 80.h),
        Container(
          height: 210.h,
          width: 320.w,
          padding: EdgeInsets.only(left: 50.w, top: 50.h),
          color: AppColours.primaryBg,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("98.4%", style: AppTextStyles.merriPerc.copyWith(height: 1)),
              Text(
                "Full-Scholarship\nSuccess Rate in 2023".toUpperCase(),
                style: AppTextStyles.sansInfo.copyWith(
                  color: AppColours.white.withValues(alpha: 0.5),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
