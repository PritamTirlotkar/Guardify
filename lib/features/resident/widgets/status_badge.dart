import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';

class StatusBadge extends StatelessWidget {
  final int status;

  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final label =
    status == 0 ? 'Pending' : status == 1 ? 'Approved' : 'Rejected';

    final color =
    status == 0 ? amber : status == 1 ? accent : rose;

    final bg =
    status == 0 ? amberDim : status == 1 ? accentDim : roseDim;

    return Container(
      padding:
      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}