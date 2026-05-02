import 'package:flutter/material.dart';
import '../widgets/placeholder_tab.dart';

class NoticesTab extends StatelessWidget {
  const NoticesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderTab(
      icon: Icons.campaign_rounded,
      label: 'Notices',
    );
  }
}