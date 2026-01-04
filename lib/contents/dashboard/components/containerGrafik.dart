import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:templateadmin/library/app_color.dart';

class ContainerGrafik extends StatelessWidget {
  const ContainerGrafik({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColor.background,
      child: Column(
        children: [
          Text(
            "Grafik Penjualan",
            style: TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 20),
          Container(
            height: 300,
            child: PieChart(
              swapAnimationCurve: Curves.bounceInOut,
              PieChartData(
                sectionsSpace: 6,
                centerSpaceRadius: 50, // ⭐ INI YANG MEMBUAT DONAT
                sections: [
                  PieChartSectionData(
                    value: 60,
                    title: '60%',
                    color: Colors.green,
                    radius: 40,
                    titleStyle: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                  PieChartSectionData(
                    value: 25,
                    title: '25%',
                    color: Colors.orange,
                    radius: 40,
                    titleStyle: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                  PieChartSectionData(
                    value: 15,
                    title: '15%',
                    color: Colors.red,
                    radius: 40,
                    titleStyle: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                  PieChartSectionData(
                    value: 20,
                    title: '15%',
                    color: Colors.blue,
                    radius: 40,
                    titleStyle: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // deskripsi
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                ListTile(
                  leading: FaIcon(
                    FontAwesomeIcons.circleXmark,
                    color: Colors.red,
                  ),
                  title: Text("Cancelled"),
                  trailing: Text(
                    "15 %",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
                ListTile(
                  leading: FaIcon(
                    FontAwesomeIcons.moneyBill,
                    color: Colors.orange,
                  ),
                  title: Text("Revenue"),
                  trailing: Text(
                    "25 %",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
                ListTile(
                  leading: FaIcon(
                    FontAwesomeIcons.chartLine,
                    color: Colors.blue,
                  ),
                  title: Text("Visitors"),
                  trailing: Text(
                    "15 %",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
                ListTile(
                  leading: FaIcon(
                    FontAwesomeIcons.circleCheck,
                    color: Colors.greenAccent,
                  ),
                  title: Text("Completed"),
                  trailing: Text(
                    "60 %",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
