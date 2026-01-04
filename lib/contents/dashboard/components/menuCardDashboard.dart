import 'package:flutter/material.dart';
import 'package:templateadmin/contents/dashboard/components/CardDashboardModel.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class MenuCardDashboard extends StatelessWidget {
  const MenuCardDashboard({
    super.key,
    required this.dashboardCards,
    required this.sidebarFlex,
  });

  final List<DashboardCardModel> dashboardCards;
  final int sidebarFlex;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.start,
      spacing: 10, // jarak horizontal antar card
      runSpacing: 10, // jarak vertikal antar baris
      direction: Axis.horizontal,
      children: List.generate(dashboardCards.length, (index) {
        final card = dashboardCards[index];

        return SizedBox(
          width: sidebarFlex >= 1
              ? 250
              : MediaQuery.of(
                  context,
                ).size.width, // ⭐ lebar card (pengganti maxCrossAxisExtent)
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: card.color,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // HEADER ICON
                Row(
                  children: [
                    Icon(card.icon, color: Colors.white, size: 30),
                    const Spacer(),
                    PopupMenuButton(
                      itemBuilder: (context) => [
                        const PopupMenuItem(
                          child: Row(
                            children: [
                              FaIcon(
                                FontAwesomeIcons.infoCircle,
                                color: Colors.white,
                              ),
                              SizedBox(width: 8),
                              Text(
                                "More",
                                style: TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // CONTENT
                Text(
                  card.value,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  card.title,
                  style: const TextStyle(fontSize: 13, color: Colors.white70),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
