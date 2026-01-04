import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:templateadmin/layouts/components/headerSidebarMobile.dart';
import 'package:templateadmin/layouts/components/listMenuMobile.dart';

class SidebarMobile extends StatelessWidget {
  const SidebarMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Sidebar header
        HeaderSidebarMobile(),
        // Sidebar content
        ListMenuMobil(
          icon: FontAwesomeIcons.home,
          onTap: () {
            // Navigasi atau logika dashboard
            debugPrint('Dashboard clicked');
          },
        ),
        ListMenuMobil(
          icon: FontAwesomeIcons.user,
          onTap: () {
            // Navigasi atau logika pengguna
            debugPrint('Pengguna clicked');
          },
        ),

        ListMenuMobil(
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
