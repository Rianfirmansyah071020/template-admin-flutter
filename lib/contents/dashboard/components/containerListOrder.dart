import 'package:flutter/material.dart';
import 'package:templateadmin/library/app_color.dart';

class ContainerListOrder extends StatelessWidget {
  const ContainerListOrder({super.key, required this.orderList});

  final List<Widget> orderList;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            "Daftar Order Baru",
            style: TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 20),
          Container(
            height: 400,
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(children: [...orderList]),
            ),
          ),
          SizedBox(height: 20),
          Container(
            height: 30,
            alignment: Alignment.center,
            width: double.infinity,
            decoration: BoxDecoration(color: AppColor.primary),
            child: Text(
              orderList.length.toString(),
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
