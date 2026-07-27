import 'dart:ui';
import 'package:flutter/material.dart';
import 'loading_state_view_checklist.dart';
import 'loading_state_view_typewritter.dart';


/// Pure content widget — no Scaffold, no TopNavBar, no tabs.
class LoadingStateView extends StatefulWidget {
  final VoidCallback onComplete;

  const LoadingStateView({super.key, required this.onComplete});

  @override
  State<LoadingStateView> createState() => _LoadingStateViewState();
}

class _LoadingStateViewState extends State<LoadingStateView>
    with SingleTickerProviderStateMixin {
  bool _showChecklist = false;
  late final AnimationController _pulseController;

  void _handleTypewriterComplete() {
    if (!mounted) return;
    setState(() => _showChecklist = true);
  }

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Stack(
        fit: StackFit.expand,
        alignment: Alignment.center,
        children: [
          // 1. Soft Reddish-Pink Floating Spotlight (Figma reference style)
          Center(
            child: AnimatedBuilder(
              animation: _pulseController,
              builder: (context, child) {
                final double scale = 0.95 + (_pulseController.value * 0.20);
                return Transform.scale(
                  scale: scale,
                  child: Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          const Color(0xFFFF5268).withOpacity(0.50),
                          const Color(0xFFFF9EAA).withOpacity(0.30),
                          Colors.white.withOpacity(0.0),
                        ],
                        stops: const [0.0, 0.55, 1.0],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // 2. Heavy Gaussian Blur
          ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 45, sigmaY: 45),
            child: Container(color: Colors.transparent),
          ),

          // 3. Foreground Content View Switcher
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 450),
            transitionBuilder: (child, animation) {
              return FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, 0.04),
                    end: Offset.zero,
                  ).animate(CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOutCubic,
                  )),
                  child: child,
                ),
              );
            },
            child: _showChecklist
                ? ChecklistView(
              key: const ValueKey('checklist'),
              onComplete: widget.onComplete,
            )
                : TypewriterMessages(
              key: const ValueKey('typewriter'),
              messages: _messages,
              onAllMessagesShown: _handleTypewriterComplete,
            ),
          ),
        ],
      ),
    );
  }

  static const List<String> _messages = [
    'Picking the best content for you...',
    'Crafting your captions and perfect hashtags...',
    'Finding the right music to match...',
    'Almost ready. Get ready to share...',
  ];
}