import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';

class BottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const BottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      (Icons.grid_view_rounded, Icons.grid_view_rounded, 'Home'),
      (Icons.people_outline_rounded, Icons.people_rounded, 'Residents'),
      (Icons.security_outlined, Icons.security_rounded, 'Guards'),
      (Icons.campaign_outlined, Icons.campaign_rounded, 'Notices'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: surface,
        border: const Border(
          top: BorderSide(color: border, width: 1),
        ),
      ),
      child: SafeArea(
        child: SizedBox(
          height: 60,
          child: Row(
            children: List.generate(items.length, (i) {
              final selected = currentIndex == i;
              return Expanded(
                child: GestureDetector(
                  onTap: () => onTap(i),
                  behavior: HitTestBehavior.opaque,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        selected ? items[i].$2 : items[i].$1,
                        color: selected ? accent : textSecondary,
                        size: 22,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        items[i].$3,
                        style: TextStyle(
                          fontSize: 10,
                          color: selected ? accent : textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}