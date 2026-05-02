import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';

class NoticesTab extends StatelessWidget {
  const NoticesTab({super.key});

  static const List<Map<String, String>> _notices = [
    {
      'title': 'Water Supply Shutdown',
      'body':
      'Water will be unavailable on Sunday 8AM–2PM for pipeline maintenance work.',
      'time': 'Today · 9:00 AM',
      'tag': 'Urgent',
    },
    {
      'title': 'Society AGM Meeting',
      'body':
      'Annual general meeting scheduled for 15th June at 6PM in the clubhouse.',
      'time': '2 days ago',
      'tag': 'Event',
    },
    {
      'title': 'Parking Slot Reallocation',
      'body':
      'New parking slots will be assigned from 1st June. Contact admin to update.',
      'time': '5 days ago',
      'tag': 'Info',
    },
    {
      'title': 'Lift Maintenance',
      'body':
      'Tower B lift will be under maintenance on 20th May. Use staircase.',
      'time': '1 week ago',
      'tag': 'Urgent',
    },
    {
      'title': 'Diwali Celebration',
      'body':
      'Society Diwali event on 12th Nov. All residents are invited to join.',
      'time': '6 months ago',
      'tag': 'Event',
    },
  ];

  Color _tagColor(String tag) {
    switch (tag) {
      case 'Urgent':
        return rose;
      case 'Event':
        return blue;
      default:
        return accent;
    }
  }

  Color _tagDim(String tag) {
    switch (tag) {
      case 'Urgent':
        return roseDim;
      case 'Event':
        return blueDim;
      default:
        return accentDim;
    }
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
                Text('Notices',
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: textPrimary,
                        letterSpacing: -0.5)),
                SizedBox(height: 4),
                Text('Society announcements',
                    style: TextStyle(fontSize: 13, color: textSecondary)),
              ],
            ),
          ),

          /// 🔽 LIST
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              itemCount: _notices.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final n = _notices[i];
                final tag = n['tag']!;

                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              n['title']!,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: textPrimary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),

                          /// TAG
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: _tagDim(tag),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Text(
                              tag,
                              style: TextStyle(
                                fontSize: 10,
                                color: _tagColor(tag),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      Text(
                        n['body']!,
                        style: const TextStyle(
                          fontSize: 13,
                          color: textSecondary,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        n['time']!,
                        style: const TextStyle(
                          fontSize: 11,
                          color: textSecondary,
                        ),
                      ),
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