import 'package:flutter/material.dart';
import 'package:templateadmin/library/app_color.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HeaderSidebarMobile extends StatelessWidget {
  const HeaderSidebarMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 100,
      color: AppColor.background,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: CircleAvatar(
                radius: 22,
                backgroundColor: AppColor.textPrimary,
                child: const Icon(
                  FontAwesomeIcons.user,
                  color: AppColor.background,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
