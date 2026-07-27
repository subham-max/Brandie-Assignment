import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Text styles mapped to the type scale used across the Smart Post screen.
///
/// FONT NOTE: The Figma design specifies "Oriflame Sans 2.0", a private
/// brand font we don't have license/files for. Using Google Fonts'
/// "Inter" as the closest open-source match (similar humanist geometric
/// proportions, open apertures, comparable x-height). To swap in the
/// real font once available: drop the .ttf files into assets/fonts/,
/// register them in pubspec.yaml under a "OriflameSans" family, and
/// replace GoogleFonts.inter(...) below with TextStyle(fontFamily:
/// 'OriflameSans', ...) — the rest of the API stays identical.
class AppTextStyles {
  AppTextStyles._();

  static TextStyle _base({
    required double fontSize,
    required FontWeight fontWeight,
    required Color color,
    double? letterSpacing,
    double? height,
    FontStyle? fontStyle,
  }) {
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
      fontStyle: fontStyle,
    );
  }

  static TextStyle get logo => _base(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 1.2,
    color: AppColors.textPrimary,
  );

  static TextStyle get tabActive => _base(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.tabActive,
  );

  static TextStyle get tabInactive => _base(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.tabInactive,
  );

  static TextStyle get badgeLabel => _base(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: AppColors.badgeText,
  );

  static TextStyle get postTitle => _base(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: AppColors.overlayText,
  );



  static TextStyle get postCounter => _base(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.overlayText,
  );

  static TextStyle get musicText => _base(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.overlayText,
  );

  static TextStyle get musicTitle => _base(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    fontStyle: FontStyle.italic,
    color: AppColors.overlayText,
  );

  static TextStyle get captionBody => _base(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    height: 1.4,
    color: AppColors.overlayText,
  );

  static TextStyle get hashtag => _base(
    fontSize: 13,
    fontWeight: FontWeight.w700,
    color: AppColors.overlayText,
  );

  static TextStyle get referralText => _base(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.italic,
    color: AppColors.overlaySecondaryText,
  );

  static TextStyle get quickShareLabel => _base(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.overlayText,
  );

  static TextStyle get loadingTitle => _base(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static TextStyle get modalTitle => _base(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );
}