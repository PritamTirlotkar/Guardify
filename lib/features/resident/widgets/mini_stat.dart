import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';

class MiniStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final Color dimColor;
  final IconData icon;

  const MiniStat({
    super.key,
    required this.label,
    required this.value,
    required this.color,
    required this.dimColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding:
        const EdgeInsets.symmetric(horizontal: 11, vertical: 13),
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: dimColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 14),
            ),
            const SizedBox(height: 9),
            Text(
              value,
              style: TextStyle(
                fontSize: value.length > 4 ? 14 : 20,
                fontWeight: FontWeight.w800,
                color: textPrimary,
                height: 1,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: const TextStyle(
                fontSize: 10,
                color: textSecondary,
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}