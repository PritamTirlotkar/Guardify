import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';
import '../widgets/stat_card.dart';
import '../widgets/action_card.dart';
import '../widgets/activity_item.dart';
import '../../../routes/app_routes.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),

            // ✅ HEADER
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        getGreeting(),
                        style: const TextStyle(
                          fontSize: 13,
                          color: textSecondary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        'Admin',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: textPrimary,
                        ),
                      ),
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
                      ),
                      child: const Icon(
                        Icons.admin_panel_settings_outlined,
                        color: accent,
                      ),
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
                          border: Border.all(
                              color: rose.withOpacity(0.3)),
                        ),
                        child: const Icon(
                          Icons.logout_rounded,
                          color: rose,
                          size: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 28),

            // ✅ STATS
            const Row(
              children: [
                StatCard(
                  label: 'Residents',
                  value: '124',
                  icon: Icons.people_rounded,
                  color: accent,
                  dimColor: accentDim,
                ),
                SizedBox(width: 12),
                StatCard(
                  label: 'Guards',
                  value: '8',
                  icon: Icons.security_rounded,
                  color: amber,
                  dimColor: amberDim,
                ),
                SizedBox(width: 12),
                StatCard(
                  label: 'Notices',
                  value: '3',
                  icon: Icons.campaign_rounded,
                  color: rose,
                  dimColor: roseDim,
                ),
              ],
            ),

            const SizedBox(height: 28),

            // ✅ QUICK ACTIONS
            const Text(
              'Quick Actions',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: textSecondary,
              ),
            ),

            const SizedBox(height: 14),

            ActionCard(
              icon: Icons.person_add_outlined,
              iconColor: accent,
              iconBg: accentDim,
              title: 'Add Resident',
              subtitle: 'Register a new flat owner or tenant',
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.addResident);
              },
            ),

            const SizedBox(height: 12),

            ActionCard(
              icon: Icons.shield_outlined,
              iconColor: amber,
              iconBg: amberDim,
              title: 'Add Guard',
              subtitle: 'Onboard a new security guard',
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.addGuard);
              },
            ),

            const SizedBox(height: 12),

            ActionCard(
              icon: Icons.campaign_outlined,
              iconColor: rose,
              iconBg: roseDim,
              title: 'Create Notice',
              subtitle: 'Broadcast a message',
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.createNotice);
              },
            ),

            const SizedBox(height: 28),

            // ✅ ACTIVITY
            const Text(
              'Recent Activity',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: textSecondary,
              ),
            ),

            const SizedBox(height: 14),

            Container(
              decoration: BoxDecoration(
                color: surface,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                children: [
                  ActivityItem(
                    icon: Icons.person_add_outlined,
                    iconColor: accent,
                    title: 'New resident added',
                    subtitle: 'Flat 4B — Rahul Sharma',
                    time: '10 min ago',
                    isLast: false,
                  ),
                  ActivityItem(
                    icon: Icons.campaign_outlined,
                    iconColor: rose,
                    title: 'Notice published',
                    subtitle: 'Water supply shutdown',
                    time: '2 hrs ago',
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

  String getGreeting() {
    final hour = DateTime.now().hour;

    if (hour < 12) {
      return 'Good morning,';
    } else if (hour < 17) {
      return 'Good afternoon,';
    } else {
      return 'Good evening,';
    }
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: border),
        ),
        title: const Text(
          'Logout',
          style: TextStyle(
            color: textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: const Text(
          'Are you sure you want to logout?',
          style: TextStyle(color: textSecondary, fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(
              'Cancel',
              style: TextStyle(color: textSecondary),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pushNamed(context, AppRoutes.login);
            },
            child: const Text(
              'Logout',
              style: TextStyle(
                color: rose,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}