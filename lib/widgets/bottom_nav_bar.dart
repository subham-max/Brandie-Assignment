import 'package:flutter/material.dart';

/// Floats over the post card image rather than sitting in a separate
/// white bar below it. A dark gradient scrim behind the icons keeps
/// them legible regardless of what's in the image behind them —
/// the same technique used for the caption text at the bottom of the
/// card, so it reads as one continuous surface.
class BottomNavBar extends StatelessWidget {
  final int activeIndex;
  final ValueChanged<int>? onTap;

  const BottomNavBar({super.key, this.activeIndex = 2, this.onTap});

  static const List<String> _iconAssets = [
    'assets/icons/Vector.png',
    'assets/icons/Vector_search.png',
    'assets/icons/Vector_home.png',
    'assets/icons/Vector_message.png',
    'assets/icons/Vector_profile.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 24, bottom: 14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.transparent,
            Colors.black.withOpacity(0.55),
          ],
          stops: const [0.0, 0.4],
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(_iconAssets.length, (index) {
            final bool isActive = index == activeIndex;
            return GestureDetector(
              onTap: () => onTap?.call(index),
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: ColorFiltered(
                  colorFilter: ColorFilter.mode(
                    isActive ? Colors.white : Colors.white70,
                    BlendMode.srcIn,
                  ),
                  child: Image.asset(
                    _iconAssets[index],
                    width: 24,
                    height: 24,
                    errorBuilder: (context, error, stackTrace) => Icon(
                      Icons.circle_outlined,
                      size: 24,
                      color: isActive ? Colors.white : Colors.white70,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}