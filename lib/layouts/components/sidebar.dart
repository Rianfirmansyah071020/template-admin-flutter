import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:templateadmin/layouts/components/headerSidebar.dart';
import 'package:templateadmin/layouts/components/listMenu.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Sidebar header
        HeaderSidebar(),
        // Sidebar content
        ListMenu(
          title: 'Dashboard',
          icon: FontAwesomeIcons.home,
          onTap: () {
            // Navigasi atau logika dashboard
            debugPrint('Dashboard clicked');
          },
        ),

        ListMenu(
          title: 'Pengguna',
          icon: FontAwesomeIcons.user,
          onTap: () {
            // Navigasi atau logika pengguna
            debugPrint('Pengguna clicked');
          },
        ),

        ListMenu(
          title: 'Transaksi',
          icon: FontAwesomeIcons.cartShopping,
          onTap: () {
            // Navigasi atau logika Transaksi
            debugPrint('Transaksi clicked');
          },
        ),
      ],
    );
  }
}
