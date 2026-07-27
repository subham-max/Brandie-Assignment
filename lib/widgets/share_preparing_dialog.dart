import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import '../helper/social_media_helper.dart'; // Adjust import path to your helper file location
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// The multi-step "preparing content" modal shown after tapping a
/// quick-share icon. Cycles through 4 stages matching the design:
/// generating link -> copying caption -> saving to profile ->
/// preparing for social media, each with its own progress fill.
///
/// Automatically triggers social deep-linking via SocialShareHelper after completion.
class SharePreparingDialog extends StatefulWidget {
  const SharePreparingDialog({super.key});

  static const List<_PreparingStep> _steps = [
    _PreparingStep(label: 'Generating your sales link..', progress: 0.25),
    _PreparingStep(label: 'Copying the caption to clipboard', progress: 0.5),
    _PreparingStep(label: 'Saving the content to your profile', progress: 0.75),
    _PreparingStep(
      label: 'Preparing the content for social media',
      progress: 1.0,
    ),
  ];

  /// Duration each step is shown before advancing to the next.
  static const Duration _stepDuration = Duration(milliseconds: 550);

  /// Shows the dialog, walks through all steps, pops automatically,
  /// and launches the targeted social media app via SocialShareHelper.
  static Future<void> show(
      BuildContext context, {
        required SocialPlatform platform,
        required String textToShare,
      }) async {
    unawaited(
      showGeneralDialog(
        context: context,
        barrierLabel: 'Preparing content',
        barrierDismissible: false,
        barrierColor: AppColors.modalScrim,
        transitionDuration: const Duration(milliseconds: 200),
        pageBuilder: (context, animation, secondaryAnimation) {
          return BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8), // Apply background blur
            child: const SharePreparingDialog(),
          );
        },
        transitionBuilder: (context, animation, secondaryAnimation, child) {
          return ScaleTransition(
            scale: CurvedAnimation(parent: animation, curve: Curves.easeOut),
            child: FadeTransition(opacity: animation, child: child),
          );
        },
      ),
    );

    final totalDuration = _stepDuration * _steps.length;
    await Future.delayed(totalDuration);

    if (context.mounted) {
      Navigator.of(context).pop();

      // Launch the selected social platform immediately after the loading ends
      await SocialShareHelper.launchPlatformApp(
        platform: platform,
        textToShare: textToShare,
      );
    }
  }

  @override
  State<SharePreparingDialog> createState() => _SharePreparingDialogState();
}

class _PreparingStep {
  final String label;
  final double progress;

  const _PreparingStep({required this.label, required this.progress});
}

class _SharePreparingDialogState extends State<SharePreparingDialog>
    with SingleTickerProviderStateMixin {
  late final AnimationController _spinController;
  int _stepIndex = 0;
  Timer? _stepTimer;

  @override
  void initState() {
    super.initState();
    _spinController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();

    _stepTimer = Timer.periodic(SharePreparingDialog._stepDuration, (timer) {
      if (_stepIndex < SharePreparingDialog._steps.length - 1) {
        setState(() => _stepIndex++);
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _stepTimer?.cancel();
    _spinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentStep = SharePreparingDialog._steps[_stepIndex];

    return Center(
      child: Container(
        width: 280,
        padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
        decoration: BoxDecoration(
          color: AppColors.modalBackground,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _SpinningLoaderIcon(
              controller: _spinController,
              imagePath: 'assets/icons/loader_image.png',
            ),
            const SizedBox(height: 20),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Text(
                currentStep.label,
                key: ValueKey(currentStep.label),
                textAlign: TextAlign.center,
                style: AppTextStyles.modalTitle,
              ),
            ),
            const SizedBox(height: 20),
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: currentStep.progress),
              duration: SharePreparingDialog._stepDuration,
              curve: Curves.easeOut,
              builder: (context, value, child) {
                return LinearProgressIndicator(
                  value: value,
                  minHeight: 8,
                  backgroundColor: AppColors.progressTrack,
                  valueColor: const AlwaysStoppedAnimation(
                    AppColors.primaryMintDark,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Mint circle background with the asset image centered inside,
/// rotating smoothly via RotationTransition.
class _SpinningLoaderIcon extends StatelessWidget {
  final AnimationController controller;
  final String imagePath;

  const _SpinningLoaderIcon({
    required this.controller,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64,
      height: 64,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.primaryMint,
      ),
      child: Center(
        child: RotationTransition(
          turns: controller,
          child: Image.asset(
            imagePath,
            width: 44,
            height: 44,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}