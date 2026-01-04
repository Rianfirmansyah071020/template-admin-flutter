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
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // 🔍 SEARCH
        Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              if (sidebarFlex <= 1)
                IconButton(
                  icon: const FaIcon(
                    FontAwesomeIcons.bars,
                    color: AppColor.textPrimary,
                  ),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                ),
              const SizedBox(width: 20),
              SizedBox(
                width: sidebarFlex == 0 ? 120 : 220,
                child: Form(
                  key: _formKey,
                  child: TextFormField(
                    decoration: const InputDecoration(
                      hintText: 'Search...',
                      isDense: true,
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        // 👤 USER PROFILE BUTTON
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: PopupMenuButton<String>(
            offset: const Offset(0, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            onSelected: (value) {
              if (value == 'logout') {
                debugPrint('Logout clicked');
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'profile',
                child: Row(
                  children: [
                    FaIcon(FontAwesomeIcons.user, size: 16),
                    const SizedBox(width: 10),
                    Text('Profile'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'settings',
                child: Row(
                  children: [
                    FaIcon(FontAwesomeIcons.gear, size: 16),
                    const SizedBox(width: 10),
                    Text('Settings'),
                  ],
                ),
              ),
              PopupMenuDivider(),
              PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    FaIcon(FontAwesomeIcons.rightFromBracket, size: 16),
                    const SizedBox(width: 10),
                    Text(
                      'Logout',
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColor.primary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 18,
                    backgroundColor: AppColor.textPrimary,
                    backgroundImage: AssetImage(
                      "assets/images/avatars/boy.png",
                    ),
                  ),
                  if (sidebarFlex != 0) ...[
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Rian Firmansyah",
                          style: TextStyle(
                            color: AppColor.textPrimary,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Administrator",
                          style: TextStyle(color: Colors.white70, fontSize: 10),
                        ),
                      ],
                    ),
                    const SizedBox(width: 6),
                    const Icon(Icons.arrow_drop_down, color: Colors.white70),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
