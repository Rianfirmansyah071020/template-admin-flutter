import 'package:flutter/material.dart';
import 'package:templateadmin/library/app_color.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HeaderSidebar extends StatelessWidget {
  const HeaderSidebar({super.key});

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
              child: Align(
                alignment: Alignment.centerLeft,
                child: CircleAvatar(
                  radius: 22,
                  backgroundColor: AppColor.textPrimary,
                  backgroundImage: AssetImage("assets/images/avatars/boy.png"),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Rian Firmansyah",
                    style: TextStyle(color: AppColor.textPrimary),
                  ),
                  Text(
                    "Admin",
                    style: TextStyle(
                      color: AppColor.success,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
