import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:th_web/app/home/widget/image_holder.dart';
import 'package:th_web/utils/app_colours.dart';
import 'package:th_web/utils/app_icons.dart';
import 'package:th_web/utils/app_images.dart';
import 'package:th_web/utils/app_text_styles.dart';
import 'package:th_web/widgets/contact_icons.dart';
import 'package:th_web/widgets/custom_stoke.dart';
import 'package:th_web/widgets/svg_holder.dart';

class ContactData {
  final String icon;
  final String title;
  final String info;

  ContactData(this.icon, this.info, {required this.title});
}

class ContactsSection extends StatelessWidget {
  ContactsSection({super.key});
  final String _title = "Start Your Inquiry";
  final String _body =
      "Your journey to elite higher education begins with a conversation. Connect with our senior consultants today.";

  final List<ContactData> _contacts = [
    ContactData(AppIcons.phone, "+1 234 567 890", title: "Tele-Communication"),
    ContactData(AppIcons.email, "YVtHc@example.com", title: "Electronic Mail"),
    ContactData(
      AppIcons.address,
      "123 Main Street, Xian, China",
      title: "HQ Address",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomStroke(),
            SizedBox(height: 34.h),
            Text(_title, style: AppTextStyles.sectionTtl),
            SizedBox(height: 23.h),
            SizedBox(
              width: 500.w,
              child: Text(_body, style: AppTextStyles.sansB2),
            ),
            SizedBox(height: 82.h),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 48.h,
              children: [
                for (var i = 0; i < _contacts.length; i++)
                  _ContactRow(data: _contacts[i]),
              ],
            ),
            SizedBox(height: 64.h),
            ContactIcons(title: "Digital Channels"),
          ],
        ),
        Container(
          color: AppColours.primaryBg,
          height: double.infinity,
          width: 600.w,
          child: ImageHolder(image: AppImages.us),
        ),
      ],
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({required this.data});

  final ContactData data;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 64.w,
          height: 64.w,
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: AppColours.white,
            border: Border.all(color: AppColours.cardBorder),
          ),
          child: SvgHolder(icon: data.icon, color: AppColours.primaryBg),
        ),
        SizedBox(width: 32.w),
        Column(
          spacing: 8.h,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              data.title.toUpperCase(),
              style: AppTextStyles.sansBtn.copyWith(color: AppColours.bodyTxt),
            ),
            Text(data.info, style: AppTextStyles.merriH2),
          ],
        ),
      ],
    );
  }
}
