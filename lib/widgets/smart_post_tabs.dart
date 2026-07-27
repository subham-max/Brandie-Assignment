import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class SmartPostTabs extends StatelessWidget {
  final String activeTab;
  final ValueChanged<String>? onTabSelected;

  const SmartPostTabs({
    super.key,
    this.activeTab = 'Smart Post',
    this.onTabSelected,
  });

  static const List<String> _tabs = [
    'Smart Post',
    'Library',
    'Communities',
    'Share&Win',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: _tabs.map((tab) {
          final bool isActive = tab == activeTab;
          return GestureDetector(
            onTap: () => onTabSelected?.call(tab),
            behavior: HitTestBehavior.opaque,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  tab,
                  softWrap: false, // Prevents vertical text wrapping
                  style: isActive
                      ? AppTextStyles.tabActive
                      : AppTextStyles.tabInactive,
                ),
                const SizedBox(height: 6),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  height: 2,
                  width: isActive ? 24 : 0, // Fixed indicator length or dynamic bar
                  color: isActive ? AppColors.tabActive : Colors.transparent,
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}