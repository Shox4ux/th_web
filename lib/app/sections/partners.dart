import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:th_web/utils/app_colours.dart';
import 'package:th_web/utils/app_text_styles.dart';

class PartnersSection extends StatefulWidget {
  const PartnersSection({super.key});

  @override
  State<PartnersSection> createState() => _PartnersSectionState();
}

class _PartnersSectionState extends State<PartnersSection> {
  final ScrollController _controller = ScrollController();
  late Timer _timer;

  final List<String> unis = [
    "Peking University",
    "Tsinghua University",
    "Fudan University",
    "Shanghai Jiao Tong University",
    "Zhejiang University",
    "University of Science and Technology of China",
    "Nanjing University",
    "Xi'an Jiaotong University",
    "Harbin Institute of Technology",
    "Sun Yat-sen University",
  ];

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
  void dispose() {
    _timer.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 65.h,
      children: [
        Text(
          "Accredited Academic Partnerships".toUpperCase(),
          style: AppTextStyles.merriPartTtl,
        ),
        SizedBox(
          height: 120.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            controller: _controller,
            itemCount: unis.length,
            physics: const BouncingScrollPhysics(),
            itemBuilder: (c, i) {
              return Container(
                width: 200.w,
                padding: EdgeInsets.all(10.h),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColours.primaryBg),
                ),
                alignment: Alignment.center,
                margin: EdgeInsets.only(right: 20.w),
                child: Text(
                  unis[i],
                  style: AppTextStyles.sansBB,
                  textAlign: TextAlign.center,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
