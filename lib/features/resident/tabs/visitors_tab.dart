import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';

import '../widgets/action_button.dart';
import '../widgets/status_badge.dart';

class VisitorsTab extends StatefulWidget {
  const VisitorsTab({super.key});

  @override
  State<VisitorsTab> createState() => _VisitorsTabState();
}

class _VisitorsTabState extends State<VisitorsTab> {
  final List<Map<String, dynamic>> _visitors = [
    {
      'name': 'Amit Verma',
      'purpose': 'Delivery — Amazon',
      'time': '5 min ago',
      'status': 0,
      'color': blueDim,
      'iconColor': blue,
    },
    {
      'name': 'Sunita Devi',
      'purpose': 'Guest — Family',
      'time': '12 min ago',
      'status': 0,
      'color': amberDim,
      'iconColor': amber,
    },
    {
      'name': 'Ravi Plumber',
      'purpose': 'Maintenance — Plumber',
      'time': 'Yesterday',
      'status': 1,
      'color': accentDim,
      'iconColor': accent,
    },
    {
      'name': 'Unknown Visitor',
      'purpose': 'Unknown purpose',
      'time': '2 days ago',
      'status': 2,
      'color': roseDim,
      'iconColor': rose,
    },
  ];

  void _updateStatus(int index, int status) {
    setState(() => _visitors[index]['status'] = status);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(22, 24, 22, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Visitor Approvals',
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: textPrimary)),
                SizedBox(height: 4),
                Text('Approve or reject gate entry requests',
                    style: TextStyle(fontSize: 13, color: textSecondary)),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              itemCount: _visitors.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final v = _visitors[i];
                final status = v['status'] as int;

                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: status == 1
                          ? accent.withOpacity(0.3)
                          : status == 2
                          ? rose.withOpacity(0.3)
                          : border,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: v['color'],
                              borderRadius: BorderRadius.circular(11),
                            ),
                            child: Icon(Icons.person_outline_rounded,
                                color: v['iconColor'], size: 18),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(v['name'],
                                    style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: textPrimary)),
                                const SizedBox(height: 2),
                                Text(v['purpose'],
                                    style: const TextStyle(
                                        fontSize: 12,
                                        color: textSecondary)),
                              ],
                            ),
                          ),
                          StatusBadge(status: status),
                        ],
                      ),
                      if (status == 0) ...[
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            Text(v['time'],
                                style: const TextStyle(
                                    fontSize: 11, color: textSecondary)),
                            const Spacer(),
                            ActionButton(
                              label: 'Reject',
                              color: rose,
                              bgColor: roseDim,
                              onTap: () => _updateStatus(i, 2),
                            ),
                            const SizedBox(width: 10),
                            ActionButton(
                              label: 'Approve',
                              color: accent,
                              bgColor: accentDim,
                              onTap: () => _updateStatus(i, 1),
                            ),
                          ],
                        ),
                      ] else ...[
                        const SizedBox(height: 8),
                        Text(v['time'],
                            style: const TextStyle(
                                fontSize: 11, color: textSecondary)),
                      ],
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}