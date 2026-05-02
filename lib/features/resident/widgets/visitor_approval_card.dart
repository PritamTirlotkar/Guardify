import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';
import 'action_button.dart';

class VisitorApprovalCard extends StatelessWidget {
  final String name;
  final String purpose;
  final String time;
  final Color avatarColor;
  final Color avatarIconColor;

  const VisitorApprovalCard({
    super.key,
    required this.name,
    required this.purpose,
    required this.time,
    required this.avatarColor,
    required this.avatarIconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: amber.withOpacity(0.25)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: avatarColor,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(
              Icons.person_outline_rounded,
              color: avatarIconColor,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  purpose,
                  style: const TextStyle(
                    fontSize: 12,
                    color: textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                time,
                style: const TextStyle(
                  fontSize: 10,
                  color: textSecondary,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  ActionButton(
                    label: 'Reject',
                    color: rose,
                    bgColor: roseDim,
                    onTap: () {},
                  ),
                  const SizedBox(width: 6),
                  ActionButton(
                    label: 'Approve',
                    color: accent,
                    bgColor: accentDim,
                    onTap: () {},
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}