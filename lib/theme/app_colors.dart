import 'package:flutter/material.dart';

/// Centralized color palette extracted from the Figma design.
/// Keeping these as constants avoids magic hex values scattered
/// across widgets and makes rebranding/theming trivial later.
class AppColors {
  AppColors._();

  // Brand
  static const Color primaryMint = Color(0xFF8FD9B6);
  static const Color primaryMintDark = Color(0xFF4CAF7D);
  static const Color blobPurple = Color(0xFFBA68C8);

  static const Color textPrimary = Color(0xFF212121);


  // Neutrals
  static const Color background = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFFAFAFA);
  // static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF6B6B6B);
  static const Color divider = Color(0xFFEAEAEA);

  // Tabs
  static const Color tabActive = Color(0xFF4CAF7D);
  static const Color tabInactive = Color(0xFF9B9B9B);

  // Overlay (on top of post image)
  static const Color overlayScrim = Color(0x99000000); // black @ 60%
  static const Color overlayText = Color(0xFFFFFFFF);
  static const Color overlaySecondaryText = Color(0xE6FFFFFF); // white @ 90%

  // Badge "Ready to share"
  static const Color badgeBackground = Color(0xCCE85D75); // pink/red @ 80%
  static const Color badgeText = Color(0xFFFFFFFF);

  // Carousel dots
  static const Color dotActive = Color(0xFFFFFFFF);
  static const Color dotInactive = Color(0x80FFFFFF); // white @ 50%

  // Modal
  static const Color modalBackground = Color(0xFFFFFFFF);
  static const Color modalScrim = Color(0x80000000); // black @ 50%
  static const Color progressTrack = Color(0xFFE0E0E0);

  // Loading screen gradient blob
  static const Color blobPink = Color(0xFFF7C6C7);
  static const Color blobOrange = Color(0xFFF5D0B8);
}