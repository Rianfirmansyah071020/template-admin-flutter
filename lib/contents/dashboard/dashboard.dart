import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:templateadmin/contents/dashboard/components/CardDashboardModel.dart';
import 'package:templateadmin/contents/dashboard/components/containerGrafik.dart';
import 'package:templateadmin/contents/dashboard/components/containerLIstMessage.dart';
import 'package:templateadmin/contents/dashboard/components/containerListOrder.dart';
import 'package:templateadmin/contents/dashboard/components/listMessage.dart';
import 'package:templateadmin/contents/dashboard/components/listOrderTransaksi.dart';
import 'package:templateadmin/contents/dashboard/components/menuCardDashboard.dart';
import 'package:templateadmin/library/app_color.dart';
import 'package:templateadmin/library/reponsive.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  final List<Widget> orderList = [
    ListOrderTransaksi(
      title: "Rian Firmansyah",
      subtitle: "Rp 12.000",
      trailing: "PENDING",
      color: Colors.yellow,
    ),
    ListOrderTransaksi(
      title: "Andi Pratama",
      subtitle: "Rp 45.000",
      trailing: "SUCCESS",
      color: Colors.green,
    ),
    ListOrderTransaksi(
      title: "Siti Aisyah",
      subtitle: "Rp 30.000",
      trailing: "CANCELLED",
      color: Colors.red,
    ),
    ListOrderTransaksi(
      title: "Budi Santoso",
      subtitle: "Rp 150.000",
      trailing: "SUCCESS",
      color: Colors.green,
    ),
    ListOrderTransaksi(
      title: "Dewi Lestari",
      subtitle: "Rp 22.500",
      trailing: "PENDING",
      color: Colors.yellow,
    ),
    ListOrderTransaksi(
      title: "Agus Salim",
      subtitle: "Rp 75.000",
      trailing: "SUCCESS",
      color: Colors.green,
    ),
    ListOrderTransaksi(
      title: "Nina Kurnia",
      subtitle: "Rp 18.000",
      trailing: "FAILED",
      color: Colors.red,
    ),
    ListOrderTransaksi(
      title: "Fajar Nugroho",
      subtitle: "Rp 250.000",
      trailing: "SUCCESS",
      color: Colors.green,
    ),
    ListOrderTransaksi(
      title: "Putri Maharani",
      subtitle: "Rp 90.000",
      trailing: "PENDING",
      color: Colors.yellow,
    ),
    ListOrderTransaksi(
      title: "Rizky Ananda",
      subtitle: "Rp 60.000",
      trailing: "SUCCESS",
      color: Colors.green,
    ),
    ListOrderTransaksi(
      title: "Yoga Prasetyo",
      subtitle: "Rp 110.000",
      trailing: "SUCCESS",
      color: Colors.green,
    ),
    ListOrderTransaksi(
      title: "Intan Permata",
      subtitle: "Rp 40.000",
      trailing: "CANCELLED",
      color: Colors.red,
    ),
    ListOrderTransaksi(
      title: "Ahmad Fauzi",
      subtitle: "Rp 85.000",
      trailing: "PENDING",
      color: Colors.yellow,
    ),
    ListOrderTransaksi(
      title: "Lia Wulandari",
      subtitle: "Rp 33.000",
      trailing: "SUCCESS",
      color: Colors.green,
    ),
    ListOrderTransaksi(
      title: "Dimas Saputra",
      subtitle: "Rp 120.000",
      trailing: "SUCCESS",
      color: Colors.green,
    ),
    ListOrderTransaksi(
      title: "Rina Oktaviani",
      subtitle: "Rp 27.500",
      trailing: "FAILED",
      color: Colors.red,
    ),
    ListOrderTransaksi(
      title: "Bayu Setiawan",
      subtitle: "Rp 200.000",
      trailing: "SUCCESS",
      color: Colors.green,
    ),
    ListOrderTransaksi(
      title: "Melati Putri",
      subtitle: "Rp 55.000",
      trailing: "PENDING",
      color: Colors.yellow,
    ),
    ListOrderTransaksi(
      title: "Arif Rahman",
      subtitle: "Rp 95.000",
      trailing: "SUCCESS",
      color: Colors.green,
    ),
    ListOrderTransaksi(
      title: "Salsa Ramadhani",
      subtitle: "Rp 48.000",
      trailing: "CANCELLED",
      color: Colors.red,
    ),
  ];

  final List<Widget> messageList = [
    ListMessage(
      title: "Rian Firmansyah",
      subtitle: "Saya mau beli produk ini",
      trailing: "2 jam yang lalu",
      color: Colors.yellow,
    ),
    ListMessage(
      title: "Andi Pratama",
      subtitle: "Apakah stok masih tersedia?",
      trailing: "3 jam yang lalu",
      color: Colors.green,
    ),
    ListMessage(
      title: "Siti Aisyah",
      subtitle: "Bisa kirim hari ini?",
      trailing: "5 jam yang lalu",
      color: Colors.blue,
    ),
    ListMessage(
      title: "Budi Santoso",
      subtitle: "Harga bisa nego?",
      trailing: "Kemarin",
      color: Colors.orange,
    ),
    ListMessage(
      title: "Dewi Lestari",
      subtitle: "Saya sudah transfer ya",
      trailing: "Kemarin",
      color: Colors.green,
    ),
    ListMessage(
      title: "Agus Salim",
      subtitle: "Mohon update status pesanan",
      trailing: "2 hari lalu",
      color: Colors.red,
    ),
    ListMessage(
      title: "Nina Kurnia",
      subtitle: "Barang sudah sampai, terima kasih",
      trailing: "2 hari lalu",
      color: Colors.green,
    ),
    ListMessage(
      title: "Fajar Nugroho",
      subtitle: "Bisa COD?",
      trailing: "3 hari lalu",
      color: Colors.purple,
    ),
    ListMessage(
      title: "Putri Maharani",
      subtitle: "Saya mau order ulang",
      trailing: "3 hari lalu",
      color: Colors.blue,
    ),
    ListMessage(
      title: "Rizky Ananda",
      subtitle: "Ada diskon tidak?",
      trailing: "4 hari lalu",
      color: Colors.orange,
    ),
    ListMessage(
      title: "Yoga Prasetyo",
      subtitle: "Tolong kirim invoice",
      trailing: "4 hari lalu",
      color: Colors.teal,
    ),
    ListMessage(
      title: "Intan Permata",
      subtitle: "Produk rusak saat diterima",
      trailing: "5 hari lalu",
      color: Colors.red,
    ),
    ListMessage(
      title: "Ahmad Fauzi",
      subtitle: "Apakah bisa refund?",
      trailing: "5 hari lalu",
      color: Colors.redAccent,
    ),
    ListMessage(
      title: "Lia Wulandari",
      subtitle: "Terima kasih pelayanannya",
      trailing: "6 hari lalu",
      color: Colors.green,
    ),
    ListMessage(
      title: "Dimas Saputra",
      subtitle: "Resi pengiriman belum update",
      trailing: "6 hari lalu",
      color: Colors.orange,
    ),
    ListMessage(
      title: "Rina Oktaviani",
      subtitle: "Saya ingin ganti alamat",
      trailing: "1 minggu lalu",
      color: Colors.blueGrey,
    ),
    ListMessage(
      title: "Bayu Setiawan",
      subtitle: "Pesanan saya sudah diproses?",
      trailing: "1 minggu lalu",
      color: Colors.amber,
    ),
    ListMessage(
      title: "Melati Putri",
      subtitle: "Barang sesuai deskripsi 👍",
      trailing: "1 minggu lalu",
      color: Colors.green,
    ),
    ListMessage(
      title: "Arif Rahman",
      subtitle: "Saya ingin membatalkan pesanan",
      trailing: "1 minggu lalu",
      color: Colors.red,
    ),
    ListMessage(
      title: "Salsa Ramadhani",
      subtitle: "Admin fast response, mantap",
      trailing: "2 minggu lalu",
      color: Colors.teal,
    ),
  ];

  final List<DashboardCardModel> dashboardCards = [
    DashboardCardModel(
      title: 'Users',
      icon: FontAwesomeIcons.users,
      color: Colors.blue,
      value: '1.250',
    ),
    DashboardCardModel(
      title: 'Orders',
      icon: FontAwesomeIcons.shoppingCart,
      color: Colors.green,
      value: '320',
    ),
    DashboardCardModel(
      title: 'Revenue',
      icon: FontAwesomeIcons.wallet,
      color: Colors.orange,
      value: 'Rp 12M',
    ),
    DashboardCardModel(
      title: 'Products',
      icon: FontAwesomeIcons.boxOpen,
      color: Colors.purple,
      value: '85',
    ),
    DashboardCardModel(
      title: 'Customers',
      icon: FontAwesomeIcons.userCheck,
      color: Colors.teal,
      value: '980',
    ),
    DashboardCardModel(
      title: 'Pending Orders',
      icon: FontAwesomeIcons.clock,
      color: Colors.amber,
      value: '42',
    ),
    DashboardCardModel(
      title: 'Completed',
      icon: FontAwesomeIcons.circleCheck,
      color: Colors.lightGreen,
      value: '278',
    ),
    DashboardCardModel(
      title: 'Cancelled',
      icon: FontAwesomeIcons.circleXmark,
      color: Colors.redAccent,
      value: '12',
    ),
    DashboardCardModel(
      title: 'Visitors',
      icon: FontAwesomeIcons.chartLine,
      color: Colors.indigo,
      value: '5.4K',
    ),
    DashboardCardModel(
      title: 'Reviews',
      icon: FontAwesomeIcons.star,
      color: Colors.deepOrange,
      value: '1.1K',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final sidebarFlex = Responsive.value<int>(
      context: context,
      mobile: 0,
      tablet: 1,
      desktop: 2,
      largeDesktop: 2,
    );

    return Padding(
      padding: const EdgeInsets.all(15.0),

      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            MenuCardDashboard(
              dashboardCards: dashboardCards,
              sidebarFlex: sidebarFlex,
            ),
            SizedBox(height: 20),
            sidebarFlex <= 1
                ? Column(
                    children: [
                      ContainerListOrder(orderList: orderList),
                      SizedBox(height: 20),
                      ContainerListMessage(messageList: messageList),
                      SizedBox(height: 20),
                      ContainerGrafik(),
                    ],
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 1,
                        child: ContainerListOrder(orderList: orderList),
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        flex: 2,
                        child: ContainerListMessage(messageList: messageList),
                      ),
                      SizedBox(width: 20),
                      Expanded(flex: 1, child: ContainerGrafik()),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}
