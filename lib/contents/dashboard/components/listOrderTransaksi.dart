import 'package:flutter/material.dart';
import 'package:templateadmin/library/app_color.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ListOrderTransaksi extends StatelessWidget {
  final String title;
  final String subtitle;
  final String trailing;
  final Color color;
  const ListOrderTransaksi({
    super.key,
    required this.title,
    required this.subtitle,
    required this.trailing,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      style: ListTileStyle.drawer,
      leading: CircleAvatar(
        radius: 20,
        backgroundColor: AppColor.primary,
        child: const Icon(FontAwesomeIcons.user, color: AppColor.textPrimary),
      ),
      title: Text(
        title,
        style: TextStyle(
          color: AppColor.textPrimary,
          fontSize: 13,
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          color: AppColor.textPrimary,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
      trailing: Text(
        trailing,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
