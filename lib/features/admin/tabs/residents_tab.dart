import 'package:flutter/material.dart';
import '../widgets/placeholder_tab.dart';

class ResidentsTab extends StatelessWidget {
  const ResidentsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderTab(
      icon: Icons.people_rounded,
      label: 'Residents',
    );
  }
}