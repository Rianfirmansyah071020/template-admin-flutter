import 'package:flutter/material.dart';
import 'package:templateadmin/layouts/main_layout.dart';
import 'package:templateadmin/library/fonts.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.darkTheme, // 👈 di sini dipakai
      debugShowCheckedModeBanner: false,
      home: SafeArea(child: MainLayout()),
    );
  }
}
