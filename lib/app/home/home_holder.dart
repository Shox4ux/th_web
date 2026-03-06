import 'package:flutter/material.dart';
import 'package:th_web/app/home/utils/section_names.dart';
import 'package:th_web/app/home/widget/app_barx.dart';
import 'package:th_web/app/sections/contacts.dart';
import 'package:th_web/app/sections/dashboard.dart';
import 'package:th_web/app/sections/footer.dart';
import 'package:th_web/app/sections/partners.dart';
import 'package:th_web/app/sections/services.dart';
import 'package:th_web/app/sections/section_base.dart';
import 'package:th_web/app/sections/about.dart';
import 'package:th_web/app/sections/success.dart';
import 'package:th_web/app/sections/team.dart';
import 'package:th_web/utils/app_colours.dart';

class HomeHolder extends StatefulWidget {
  const HomeHolder({super.key});

  @override
  State<HomeHolder> createState() => _HomeHolderState();
}

class _HomeHolderState extends State<HomeHolder> {
  void scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarx(scrollToSection: scrollToSection),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SectionBase(
              scrollKey: scrollKeys[SectionNames.dashboard]!,
              child: DashboardSection(),
            ),
            SectionBase(
              scrollKey: scrollKeys[SectionNames.about]!,
              bgColor: AppColours.greyBg,
              child: AboutSection(),
            ),
            SectionBase(
              verticalPadding: 130,
              scrollKey: scrollKeys[SectionNames.services]!,
              child: ServicesSection(),
            ),
            SectionBase(
              height: 500,
              verticalPadding: 100,
              scrollKey: scrollKeys[SectionNames.partners]!,
              child: PartnersSection(),
            ),
            SectionBase(
              bgColor: AppColours.greyBg,
              verticalPadding: 130,
              scrollKey: scrollKeys[SectionNames.success]!,
              child: SuccessSection(),
            ),
            SectionBase(
              verticalPadding: 130,
              scrollKey: scrollKeys[SectionNames.team]!,
              child: TeamSection(),
            ),
            SectionBase(
              bgColor: AppColours.greyBg,
              verticalPadding: 130,
              scrollKey: scrollKeys[SectionNames.contacts]!,
              child: ContactsSection(),
            ),
            SectionBase(
              verticalPadding: 130,
              bgColor: AppColours.blackBg,
              height: 600,
              child: Footer(),
            ),
          ],
        ),
      ),
    );
  }
}
