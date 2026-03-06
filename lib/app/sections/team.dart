import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:th_web/app/home/widget/image_holder.dart';
import 'package:th_web/utils/app_colours.dart';
import 'package:th_web/utils/app_images.dart';
import 'package:th_web/utils/app_text_styles.dart';
import 'package:th_web/widgets/custom_stoke.dart';

class TeamSection extends StatefulWidget {
  const TeamSection({super.key});

  @override
  State<TeamSection> createState() => _TeamSectionState();
}

class _TeamSectionState extends State<TeamSection> {
  final String _title = "Expert Leadership";

  final String _body =
      "Our partners bring decades of combined experience from university admissions, diplomatic\nrelations, and academic administration.";
  final ScrollController _controller = ScrollController();
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _setTimer();
    _autoScroll();
  }

  void _setTimer() {
    _timer = Timer.periodic(const Duration(milliseconds: 40), (timer) {
      _controller.addListener(() {
        if (_controller.position.pixels >=
            _controller.position.maxScrollExtent) {
          // jump back smoothly
          _controller.jumpTo(0);
        }
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _autoScroll() {
    Future.doWhile(() async {
      await Future.delayed(const Duration(milliseconds: 30));

      if (_controller.hasClients) {
        _controller.animateTo(
          _controller.offset + 1,
          duration: const Duration(milliseconds: 30),
          curve: Curves.linear,
        );
      }

      return true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _InfoColumn(title: _title, body: _body),
        SizedBox(height: 82.h),
        Expanded(
          child: ListView.builder(
            itemCount: 12,
            controller: _controller,
            scrollDirection: Axis.horizontal,
            itemBuilder: (c, i) => _TeamCard(),
          ),
        ),
      ],
    );
  }
}

class _TeamCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 50.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColours.cardBorder),
            ),
            width: 260.w,
            height: 280.h,
            child: ImageHolder(image: AppImages.pro1),
          ),
          SizedBox(height: 32.h),
          Text("Dr. Zhang Li", style: AppTextStyles.merriH2),
          SizedBox(height: 8.h),
          Text("Senior Strategy Partner", style: AppTextStyles.sansBB),
          SizedBox(height: 24.h),

          SizedBox(
            width: 260.w,
            child: Text(
              "Former Dean of Foreign Admissions with 25 years in the Chinese higher education sector.",
              maxLines: 4,
              style: AppTextStyles.sans14W400,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoColumn extends StatelessWidget {
  const _InfoColumn({required String title, required String body})
    : _title = title,
      _body = body;

  final String _title;
  final String _body;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CustomStroke(),
        SizedBox(height: 33.h),
        Text(_title, style: AppTextStyles.sectionTtl),
        SizedBox(height: 24.h),
        Text(
          _body,
          textAlign: TextAlign.center,
          style: AppTextStyles.sansB2.copyWith(color: AppColours.bodyTxt),
        ),
      ],
    );
  }
}
