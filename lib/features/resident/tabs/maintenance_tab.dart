import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';
import '../widgets/section_header.dart';

class MaintenanceTab extends StatelessWidget {
  const MaintenanceTab({super.key});

  static const List<Map<String, dynamic>> _history = [
    {'month': 'May 2025', 'amount': '₹2,400', 'due': '10 May', 'paid': false},
    {'month': 'Apr 2025', 'amount': '₹2,400', 'due': '10 Apr', 'paid': true},
    {'month': 'Mar 2025', 'amount': '₹2,400', 'due': '10 Mar', 'paid': true},
    {'month': 'Feb 2025', 'amount': '₹2,200', 'due': '10 Feb', 'paid': true},
    {'month': 'Jan 2025', 'amount': '₹2,200', 'due': '10 Jan', 'paid': false},
    {'month': 'Dec 2024', 'amount': '₹2,200', 'due': '10 Dec', 'paid': true},
    {'month': 'Nov 2024', 'amount': '₹2,200', 'due': '10 Nov', 'paid': true},
    {'month': 'Oct 2024', 'amount': '₹2,000', 'due': '10 Oct', 'paid': true},
    {'month': 'Sep 2024', 'amount': '₹2,000', 'due': '10 Sep', 'paid': false},
    {'month': 'Aug 2024', 'amount': '₹2,000', 'due': '10 Aug', 'paid': true},
    {'month': 'Jul 2024', 'amount': '₹2,000', 'due': '10 Jul', 'paid': true},
    {'month': 'Jun 2024', 'amount': '₹2,000', 'due': '10 Jun', 'paid': true},
  ];

  @override
  Widget build(BuildContext context) {
    final unpaid =
    _history.where((m) => m['paid'] == false).toList();

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),

            const Text('Maintenance',
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: textPrimary,
                    letterSpacing: -0.5)),
            const SizedBox(height: 4),

            const Text('Flat 4B · Tower A',
                style: TextStyle(fontSize: 13, color: textSecondary)),

            const SizedBox(height: 20),

            /// 🔴 Due Summary Card (FULL ORIGINAL)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: roseDim,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: rose.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.warning_amber_rounded,
                          color: rose, size: 16),
                      SizedBox(width: 6),
                      Text('Amount Due',
                          style: TextStyle(
                              fontSize: 12,
                              color: rose,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.5)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '₹${unpaid.fold(0, (sum, m) {
                          final raw = (m['amount'] as String)
                              .replaceAll('₹', '')
                              .replaceAll(',', '');
                          return sum + int.parse(raw);
                        }).toString().replaceAllMapped(
                            RegExp(r'(\d)(?=(\d{3})+$)'),
                                (m) => '${m[1]},')}',
                        style: const TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w800,
                            color: textPrimary,
                            letterSpacing: -1),
                      ),
                      const SizedBox(width: 8),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(
                            '${unpaid.length} month${unpaid.length != 1 ? 's' : ''} overdue',
                            style: const TextStyle(
                                fontSize: 12,
                                color: textSecondary)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    height: 44,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: rose,
                        foregroundColor: bg,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(10)),
                      ),
                      child: const Text('Pay Now',
                          style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700)),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            const SectionHeader(title: 'PAYMENT HISTORY'),
            const SizedBox(height: 12),

            /// 🧾 HISTORY LIST (FULL ORIGINAL)
            Container(
              decoration: BoxDecoration(
                color: surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: border),
              ),
              child: Column(
                children: List.generate(_history.length, (i) {
                  final m = _history[i];
                  final paid = m['paid'] as bool;

                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 13),
                        child: Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: paid
                                    ? greenDim
                                    : roseDim,
                                borderRadius:
                                BorderRadius.circular(10),
                              ),
                              child: Icon(
                                  paid
                                      ? Icons.check_rounded
                                      : Icons.close_rounded,
                                  color:
                                  paid ? green : rose,
                                  size: 16),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Text(m['month'],
                                      style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight:
                                          FontWeight.w500,
                                          color: textPrimary)),
                                  const SizedBox(height: 2),
                                  Text(
                                      'Due: ${m['due']}',
                                      style: const TextStyle(
                                          fontSize: 11,
                                          color:
                                          textSecondary)),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.end,
                              children: [
                                Text(m['amount'],
                                    style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight:
                                        FontWeight.w700,
                                        color: textPrimary)),
                                const SizedBox(height: 3),
                                Container(
                                  padding:
                                  const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2),
                                  decoration: BoxDecoration(
                                    color: paid
                                        ? greenDim
                                        : roseDim,
                                    borderRadius:
                                    BorderRadius.circular(
                                        4),
                                  ),
                                  child: Text(
                                      paid ? 'Paid' : 'Unpaid',
                                      style: TextStyle(
                                          fontSize: 10,
                                          color: paid
                                              ? green
                                              : rose,
                                          fontWeight:
                                          FontWeight.w600)),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      if (i < _history.length - 1)
                        const Divider(
                          height: 1,
                          thickness: 1,
                          color: border,
                          indent: 16,
                          endIndent: 16,
                        ),
                    ],
                  );
                }),
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}