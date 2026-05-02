import 'package:flutter/material.dart';


import '../../../theme/app_colors.dart';
import '../tabs/home_tab.dart';
import '../tabs/visitors_tab.dart';
import '../tabs/maintenance_tab.dart';
import '../tabs/notices_tab.dart';
import '../widgets/bottom_nav.dart';

class ResidentScreen extends StatefulWidget {
  const ResidentScreen({super.key});

  @override
  State<ResidentScreen> createState() => _ResidentScreenState();
}

class _ResidentScreenState extends State<ResidentScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomeTab(),
    VisitorsTab(),
    MaintenanceTab(),
    NoticesTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNav(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}