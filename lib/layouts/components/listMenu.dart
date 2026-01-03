import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:templateadmin/library/app_color.dart';

class ListMenu extends StatefulWidget {
  const ListMenu({
    super.key,
    required this.title,
    required this.icon,
    this.onTap,
    this.isActive = false,
  });

  final String title;
  final IconData icon;
  final VoidCallback? onTap;
  final bool isActive;

  @override
  State<ListMenu> createState() => _ListMenuState();
}

class _ListMenuState extends State<ListMenu> {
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
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: showHighlight
                ? AppColor
                      .card // 👈 background saat hover / active
                : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              FaIcon(
                widget.icon,
                size: 18,
                color: showHighlight
                    ? AppColor.primary
                    : AppColor.textSecondary,
              ),
              const SizedBox(width: 12),
              Text(
                widget.title,
                style: TextStyle(
                  fontSize: 13,
                  color: showHighlight
                      ? AppColor.textPrimary
                      : AppColor.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
