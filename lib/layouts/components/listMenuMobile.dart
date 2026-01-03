import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:templateadmin/library/app_color.dart';

class ListMenuMobil extends StatefulWidget {
  const ListMenuMobil({
    super.key,
    required this.icon,
    this.onTap,
    this.isActive = false,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final bool isActive;

  @override
  State<ListMenuMobil> createState() => _ListMenuMobilState();
}

class _ListMenuMobilState extends State<ListMenuMobil> {
  bool _isHover = false;

  @override
  Widget build(BuildContext context) {
    final bool showHighlight = _isHover || widget.isActive;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHover = true),
      onExit: (_) => setState(() => _isHover = false),
      child: InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(8),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: showHighlight
                ? AppColor
                      .card // 👈 background saat hover / active
                : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: FaIcon(
            widget.icon,
            size: 24,
            color: showHighlight ? AppColor.primary : AppColor.textSecondary,
          ),
        ),
      ),
    );
  }
}
