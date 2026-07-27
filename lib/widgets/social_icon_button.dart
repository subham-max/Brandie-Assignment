import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/smart_post_model.dart';
import '../theme/app_colors.dart';

class SocialIconButton extends StatelessWidget {
  final ShareDestination destination;
  final VoidCallback onTap;

  const SocialIconButton({
    super.key,
    required this.destination,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Share to ${destination.label}',
      child: GestureDetector(
        onTap: () {
          HapticFeedback.lightImpact();
          onTap();
        },
        child: Container(
          width: 32,
          height: 32,
          margin: const EdgeInsets.only(right: 10),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.transparent, // Changed from AppColors.surface to transparent
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.asset(
            destination.iconAsset,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => const Icon(
              Icons.share_outlined,
              size: 16,
              color: AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}