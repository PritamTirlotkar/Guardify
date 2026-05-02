import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';
import '../widgets/mini_stat.dart';
import '../widgets/section_header.dart';
import '../widgets/visitor_approval_card.dart';
import '../widgets/notice_item.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: border),
        ),
        title: const Text('Logout',
            style: TextStyle(
                color: textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w700)),
        content: const Text('Are you sure you want to logout?',
            style: TextStyle(color: textSecondary, fontSize: 14)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel',
                  style: TextStyle(color: textSecondary))),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pushReplacementNamed(context, '/login');
            },
            child: const Text('Logout',
                style: TextStyle(color: rose, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning,';
    if (hour < 17) return 'Good afternoon,';
    return 'Good evening,';
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),

            /// HEADER
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(getGreeting(),
                          style: const TextStyle(
                              fontSize: 13, color: textSecondary)),
                      const SizedBox(height: 2),
                      const Text('Priya Sharma',
                          style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              color: textPrimary,
                              letterSpacing: -0.5)),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: accentDim,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: accent.withOpacity(0.3)),
                      ),
                      child: const Icon(Icons.person_outline_rounded,
                          color: accent, size: 20),
                    ),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: () => _showLogoutDialog(context),
                      child: Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: roseDim,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: rose.withOpacity(0.3)),
                        ),
                        child: const Icon(Icons.logout_rounded,
                            color: rose, size: 18),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 8),

            Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: accentDim,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text('Flat 4B · Tower A',
                  style: TextStyle(
                      fontSize: 12,
                      color: accent,
                      fontWeight: FontWeight.w600)),
            ),

            const SizedBox(height: 28),

            Row(
              children: const [
                MiniStat(
                    label: 'Pending\nVisitors',
                    value: '2',
                    color: amber,
                    dimColor: amberDim,
                    icon: Icons.person_pin_circle_outlined),
                SizedBox(width: 12),
                MiniStat(
                    label: 'Due\nMaintenance',
                    value: '₹2,400',
                    color: rose,
                    dimColor: roseDim,
                    icon: Icons.account_balance_wallet_outlined),
                SizedBox(width: 12),
                MiniStat(
                    label: 'New\nNotices',
                    value: '3',
                    color: blue,
                    dimColor: blueDim,
                    icon: Icons.campaign_outlined),
              ],
            ),

            const SizedBox(height: 28),

            const SectionHeader(title: 'PENDING APPROVALS'),
            const SizedBox(height: 12),

            const VisitorApprovalCard(
              name: 'Amit Verma',
              purpose: 'Delivery — Amazon',
              time: 'Waiting · 5 min',
              avatarColor: blueDim,
              avatarIconColor: blue,
            ),

            const SizedBox(height: 10),

            const VisitorApprovalCard(
              name: 'Sunita Devi',
              purpose: 'Guest — Family',
              time: 'Waiting · 12 min',
              avatarColor: amberDim,
              avatarIconColor: amber,
            ),

            const SizedBox(height: 28),

            const SectionHeader(title: 'RECENT NOTICES'),
            const SizedBox(height: 12),

            Container(
              decoration: BoxDecoration(
                color: surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: border),
              ),
              child: const Column(
                children: [
                  NoticeItem(
                    title: 'Water Supply Shutdown',
                    body:
                    'Water will be unavailable on Sunday 8AM–2PM for maintenance.',
                    time: 'Today',
                    isLast: false,
                  ),
                  NoticeItem(
                    title: 'Society AGM Meeting',
                    body:
                    'Annual general meeting scheduled for 15th June at 6PM.',
                    time: '2 days ago',
                    isLast: true,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}