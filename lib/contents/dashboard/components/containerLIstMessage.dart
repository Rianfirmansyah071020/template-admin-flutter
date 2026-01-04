import 'package:flutter/material.dart';
import 'package:templateadmin/library/app_color.dart';

class ContainerListMessage extends StatelessWidget {
  const ContainerListMessage({super.key, required this.messageList});

  final List<Widget> messageList;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10.0),
      decoration: BoxDecoration(
        color: AppColor.background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            "Message",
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
              child: Column(children: [...messageList]),
            ),
          ),
        ],
      ),
    );
  }
}
