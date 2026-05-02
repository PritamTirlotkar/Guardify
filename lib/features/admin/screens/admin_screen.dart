import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../tabs/home_tab.dart';
import '../tabs/residents_tab.dart';
import '../tabs/guards_tab.dart';
import '../tabs/notices_tab.dart';
import '../widgets/bottom_nav.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomeTab(),
    ResidentsTab(),
    GuardsTab(),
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