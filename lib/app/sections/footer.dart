import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:th_web/utils/app_colours.dart';
import 'package:th_web/utils/app_text_styles.dart';
import 'package:th_web/widgets/contact_icons.dart';
import 'package:th_web/widgets/logo_row.dart';

class FooterData {
  final String title;
  final List<String> subTitles;
  FooterData(this.title, this.subTitles);
}

class Footer extends StatelessWidget {
  Footer({super.key});

  final String _info =
      "Dedicated to empowering the next generation of global leaders through unprecedented access to Chinese higher education. We operate on the principles of transparency, precision, and academic excellence.";

  final List<FooterData> _footerData = [
    FooterData("Strategic", [
      "Scholarships",
      "Visa Support",
      "C9 Registry",
      "Alumni Network",
    ]),
    FooterData("Company", [
      "Our Values",
      "Careers",
      "Global Offices",
      "Sustainability",
    ]),
  ];

  final List<String> _footerTxt = [
    "© 2026 TH Global Education Consulting Ltd. All\nrights reserved.",
    "Terms of\nEngagement",
    "Global Privacy\nMatrix",
    "China PRC\nLicensing",
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _LogoColumn(info: _info),
            _InfoColumn(
              title: _footerData[0].title,
              subTitles: _footerData[0].subTitles,
            ),
            _InfoColumn(
              title: _footerData[1].title,
              subTitles: _footerData[1].subTitles,
            ),
            ContactIcons(
              title: "Connect with us",
              spacing: 40.w,
              titleColor: AppColours.primaryBg,
              iconBgColor: AppColours.blackBg,
              crossAxisAlignment: CrossAxisAlignment.end,
            ),
          ],
        ),
        Column(
          spacing: 48.h,
          children: [
            Container(
              width: double.infinity,
              height: 1.h,
              color: AppColours.white.withValues(alpha: 0.2),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (var i = 0; i < _footerTxt.length; i++)
                  _FooterTxt(_footerTxt[i]),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class _FooterTxt extends StatelessWidget {
  const _FooterTxt(this._txt);
  final String _txt;

  @override
  Widget build(BuildContext context) {
    return Text(
      _txt.toUpperCase(),
      style: AppTextStyles.imgTxt.copyWith(
        color: AppColours.white.withValues(alpha: 0.3),
        letterSpacing: 3.5,
        fontSize: 10.sp,
      ),
    );
  }
}

class _InfoColumn extends StatelessWidget {
  const _InfoColumn({required this.title, required this.subTitles});
  final String title;
  final List<String> subTitles;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 40.h,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title.toUpperCase(),
          style: AppTextStyles.merriPartTtl.copyWith(
            letterSpacing: 2.4,
            color: AppColours.primaryBg,
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 25.h,
          children: [for (var txt in subTitles) _InfoTxt(txt: txt)],
        ),
      ],
    );
  }
}

class _InfoTxt extends StatelessWidget {
  const _InfoTxt({required this.txt});

  final String txt;
  @override
  Widget build(BuildContext context) {
    return Text(
      txt.toUpperCase(),
      style: AppTextStyles.sans14W400.copyWith(
        fontSize: 12.sp,
        color: AppColours.white.withValues(alpha: 0.6),
      ),
    );
  }
}

class _LogoColumn extends StatelessWidget {
  const _LogoColumn({required String info}) : _info = info;

  final String _info;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      spacing: 46.h,
      children: [
        LogoRow(fontSize: 26.sp, iconSize: 40.w),
        SizedBox(
          width: 430.w,
          child: Text(
            _info,
            maxLines: 4,
            style: AppTextStyles.sans14W400.copyWith(
              color: AppColours.white.withValues(alpha: 0.6),
            ),
          ),
        ),
      ],
    );
  }
}
