import 'dart:async';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class ChecklistView extends StatefulWidget {
  final VoidCallback onComplete;

  const ChecklistView({super.key, required this.onComplete});

  @override
  State<ChecklistView> createState() => _ChecklistViewState();
}

class _ChecklistViewState extends State<ChecklistView> {
  final List<Timer> _timers = [];
  int _visibleCount = 0;
  bool _showAllSet = false;

  static const List<String> _items = [
    'Preparing popular content for you',
    'Crafting a caption to boost engagement',
    'Adding your personal referral link and code',
    'Finding trending songs on other social media',
  ];

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < _items.length; i++) {
      _timers.add(Timer(Duration(milliseconds: 300 + i * 500), () {
        if (!mounted) return;
        setState(() => _visibleCount = i + 1);
      }));
    }

    final allSetDelay = Duration(milliseconds: 300 + _items.length * 500 + 400);
    _timers.add(Timer(allSetDelay, () {
      if (!mounted) return;
      setState(() => _showAllSet = true);
    }));

    _timers.add(Timer(allSetDelay + const Duration(milliseconds: 1100), () {
      if (!mounted) return;
      widget.onComplete();
    }));
  }

  @override
  void dispose() {
    for (final t in _timers) {
      t.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Building personalised\nSmart Posts for you!',
            textAlign: TextAlign.center,
            style: AppTextStyles.loadingTitle,
          ),
          const SizedBox(height: 24),
          ...List.generate(_items.length, (index) {
            final bool visible = index < _visibleCount;
            return AnimatedOpacity(
              duration: const Duration(milliseconds: 350),
              opacity: visible ? 1 : 0,
              child: AnimatedSlide(
                duration: const Duration(milliseconds: 350),
                curve: Curves.easeOutCubic,
                offset: visible ? Offset.zero : const Offset(0, 0.15),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: visible ? 1.0 : 0.0),
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.elasticOut,
                        builder: (context, scale, child) =>
                            Transform.scale(scale: scale, child: child),
                        child: Container(
                          width: 22,
                          height: 22,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primaryMintDark,
                          ),
                          child: const Icon(
                            Icons.check_rounded,
                            size: 14,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _items[index],
                          style: AppTextStyles.modalTitle.copyWith(
                            decoration: index == _items.length - 1
                                ? TextDecoration.underline
                                : null,
                            decorationColor: AppColors.primaryMintDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
          const SizedBox(height: 24),
          AnimatedOpacity(
            duration: const Duration(milliseconds: 400),
            opacity: _showAllSet ? 1 : 0,
            child: Text(
              'All set! Get ready to share…',
              textAlign: TextAlign.center,
              style: AppTextStyles.loadingTitle.copyWith(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}