import 'package:flutter/material.dart';
import 'package:th_web/app/home/utils/section_names.dart';
import 'package:th_web/utils/app_colours.dart';
import 'package:th_web/utils/app_text_styles.dart';
import 'package:th_web/widgets/logo_row.dart';

final Map<String, GlobalKey> scrollKeys = {
  SectionNames.dashboard: GlobalKey(debugLabel: SectionNames.dashboard),
  SectionNames.about: GlobalKey(debugLabel: SectionNames.about),
  SectionNames.services: GlobalKey(debugLabel: SectionNames.services),
  SectionNames.partners: GlobalKey(debugLabel: SectionNames.partners),
  SectionNames.success: GlobalKey(debugLabel: SectionNames.success),
  SectionNames.team: GlobalKey(debugLabel: SectionNames.team),
  SectionNames.contacts: GlobalKey(debugLabel: SectionNames.contacts),
};

class AppBarx extends StatelessWidget implements PreferredSizeWidget {
  const AppBarx({super.key, this.scrollToSection});
  final void Function(GlobalKey key)? scrollToSection;

  @override
  // This tells the Scaffold how much space to set aside
  Size get preferredSize => const Size.fromHeight(80.0);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 2,
      toolbarHeight: 80,
      shadowColor: Colors.black.withValues(alpha: 0.5),
      titleSpacing: 0,
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 160.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 44,
          children: [
            LogoRow(),
            for (var entry in scrollKeys.entries) ...[
              _navSec(
                entry.key,
                entry.value,
                () => scrollToSection!(entry.value),
                entry.value == scrollKeys[SectionNames.contacts],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

Widget _navSec(
  String label,
  GlobalKey sectionKey,
  Function()? scrollToSection,
  bool isBtn,
) {
  return isBtn
      ? Container(
          height: 48,
          width: 180,
          decoration: BoxDecoration(color: AppColours.primaryBg),
          child: TextButton(
            onPressed: scrollToSection,
            child: Text(label, style: AppTextStyles.sansBtn),
          ),
        )
      : TextButton(
          onPressed: scrollToSection,
          child: Text(label, style: AppTextStyles.sansAB),
        );
}
