import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// The "🎵 Recommended: <song> by <artist>" strip overlaid on the post image.
class MusicRecommendationChip extends StatelessWidget {
  final String songTitle;
  final String artist;

  const MusicRecommendationChip({
    super.key,
    required this.songTitle,
    required this.artist,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      color: AppColors.overlayScrim,
      child: Row(
        children: [
          const Icon(Icons.music_note, color: Colors.white, size: 14),
          const SizedBox(width: 6),
          Expanded(
            child: RichText(
              overflow: TextOverflow.ellipsis,
              text: TextSpan(
                style: AppTextStyles.musicText,
                children: [
                  const TextSpan(text: 'Recommended: '),
                  TextSpan(text: songTitle, style: AppTextStyles.musicTitle),
                  TextSpan(text: ' by $artist'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}