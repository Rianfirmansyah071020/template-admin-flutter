import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:templateadmin/contents/dashboard/dashboard.dart';
import 'package:templateadmin/layouts/components/drawerSidebar.dart';
import 'package:templateadmin/layouts/components/headerSidebar.dart';
import 'package:templateadmin/layouts/components/headerSidebarMobile.dart';
import 'package:templateadmin/layouts/components/listMenu.dart';
import 'package:templateadmin/layouts/components/listMenuMobile.dart';
import 'package:templateadmin/layouts/components/searchProfilUser.dart';

import 'package:templateadmin/library/app_color.dart';
import 'package:templateadmin/library/reponsive.dart';

class MainLayout extends StatelessWidget {
  const MainLayout({super.key});

  @override
  Widget build(BuildContext context) {
    final sidebarFlex = Responsive.value<int>(
      context: context,
      mobile: 0,
      tablet: 1,
      desktop: 2,
      largeDesktop: 2,
    );

    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

    int currentIndex = 0;
    final List<Widget> pages = const [DashboardView()];

    return Scaffold(
      drawer: DrawerSidebar(),
      body: SafeArea(
        child: Row(
          children: [
            // Sidebar (Desktop only)
            if (sidebarFlex == 2)
              Expanded(
                flex: 1,
                child: Container(
                  height: double.infinity,
                  color: AppColor.background,
                  child: SingleChildScrollView(
                    child: Column(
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
                    ),
                  ),
                ),
              ),
            if (sidebarFlex <= 1 && sidebarFlex > 0)
              Container(
                height: double.infinity,
                color: AppColor.background,
                width: 70,
                child: SingleChildScrollView(
                  child: Column(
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
                  ),
                ),
              ),

            // Main content
            Expanded(
              flex: 6,
              child: Container(
                color: AppColor.surface,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SearchProfilUser(
                      sidebarFlex: sidebarFlex,
                      formKey: _formKey,
                    ),

                    Expanded(
                      child: IndexedStack(index: currentIndex, children: pages),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
