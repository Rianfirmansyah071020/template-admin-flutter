import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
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
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
