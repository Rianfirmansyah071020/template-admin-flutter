import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:templateadmin/library/app_color.dart';
import 'package:templateadmin/library/reponsive.dart';

class SearchProfilUser extends StatelessWidget {
  const SearchProfilUser({
    super.key,
    required this.sidebarFlex,
    required GlobalKey<FormState> formKey,
  }) : _formKey = formKey;

  final int sidebarFlex;
  final GlobalKey<FormState> _formKey;

  @override
  Widget build(BuildContext context) {
    final sidebarFlex = Responsive.value<int>(
      context: context,
      mobile: 0,
      tablet: 1,
      desktop: 2,
      largeDesktop: 2,
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Search (fixed width)
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            children: [
              if (sidebarFlex <= 1)
                Builder(
                  builder: (context) => IconButton(
                    icon: const FaIcon(
                      FontAwesomeIcons.bars,
                      color: AppColor.textPrimary,
                    ),
                    onPressed: () {
                      Scaffold.of(context).openDrawer();
                    },
                  ),
                ),
              SizedBox(width: 30),
              SizedBox(
                width: sidebarFlex == 0 ? 100 : 200,
                child: Form(
                  key: _formKey,
                  child: TextFormField(
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Search',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter some text';
                      }
                      return null;
                    },
                  ),
                ),
              ),
            ],
          ),
        ),

        // Content (flexible)
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            width: sidebarFlex == 0 ? 60 : 200,
            decoration: BoxDecoration(
              color: AppColor.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: AppColor.textPrimary,
                    child: const Icon(
                      FontAwesomeIcons.user,
                      color: AppColor.background,
                    ),
                  ),

                  sidebarFlex == 0
                      ? const SizedBox()
                      : Row(
                          children: [
                            SizedBox(width: 10),
                            Text(
                              "Rian Firmansyah",
                              style: TextStyle(
                                color: AppColor.textPrimary,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
