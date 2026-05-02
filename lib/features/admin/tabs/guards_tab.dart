import 'package:flutter/material.dart';
import '../widgets/placeholder_tab.dart';

class GuardsTab extends StatelessWidget {
  const GuardsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderTab(
      icon: Icons.security_rounded,
      label: 'Guards',
    );
  }
}