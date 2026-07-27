import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class TopNavBar extends StatelessWidget {
  final VoidCallback? onCameraTap;

  const TopNavBar({super.key, this.onCameraTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: SizedBox(
        height: 40,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Centering via Stack+Center (rather than Row+spaceBetween)
            // means the wordmark stays visually centered regardless of
            // the camera icon's width — matches the design exactly.
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('ORIFLAME', style: AppTextStyles.logo),
                  const SizedBox(height: 1),
                  Text(
                    'SWEDEN',
                    style: AppTextStyles.logo.copyWith(
                      fontSize: 8,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 2,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: onCameraTap,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    color: AppColors.primaryMint,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.camera_alt_outlined,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}