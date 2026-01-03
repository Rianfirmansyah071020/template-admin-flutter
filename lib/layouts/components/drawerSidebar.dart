import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:templateadmin/layouts/components/listMenu.dart';

class DrawerSidebar extends StatelessWidget {
  const DrawerSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.black.withOpacity(0.7),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          ListMenu(
            title: 'Dashboard',
            icon: FontAwesomeIcons.home,
            onTap: () {
              Navigator.pop(context);
              debugPrint('Dashboard clicked');
            },
          ),
          ListMenu(
            title: 'Pengguna',
            icon: FontAwesomeIcons.user,
            onTap: () {
              Navigator.pop(context);
              debugPrint('Pengguna clicked');
            },
          ),
          ListMenu(
            title: 'Transaksi',
            icon: FontAwesomeIcons.cartShopping,
            onTap: () {
              Navigator.pop(context);
              debugPrint('Transaksi clicked');
            },
          ),
        ],
      ),
    );
  }
}
