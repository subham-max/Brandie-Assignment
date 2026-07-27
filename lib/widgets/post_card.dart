import 'package:flutter/material.dart';
import '../models/smart_post_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'post_image_carousal.dart';
import 'music_recomendation_chip.dart';
import 'quick_share_row.dart';

class PostCard extends StatefulWidget {
  final SmartPostCampaign campaign;
  final List<ShareDestination> shareDestinations;
  final ValueChanged<ShareDestination> onShareTap;

  const PostCard({
    super.key,
    required this.campaign,
    required this.shareDestinations,
    required this.onShareTap,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final currentItem = widget.campaign.items[_currentIndex];

    return LayoutBuilder(
      builder: (context, constraints) {
        return SizedBox(
          // Fills the entire Stack area now — no horizontal margin,
          // no rounded corners at top since it runs edge-to-edge like
          // the Figma (adjust borderRadius below if you want top
          // corners rounded against the tab bar above).
          height: constraints.maxHeight,
          width: double.infinity,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Stack(
              fit: StackFit.expand,
              children: [
                PostImageCarousel(
                  imageUrls: widget.campaign.items
                      .map((item) => item.imageUrl)
                      .toList(),
                  onPageChanged: (index) =>
                      setState(() => _currentIndex = index),
                ),

                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 90,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(0.45),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  right: 12,
                  child: _PostHeader(
                    campaign: widget.campaign,
                    currentIndex: _currentIndex,
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                        stops: const [0.0, 0.3],
                      ),
                    ),
                    // Extra bottom padding (90px) reserves space so the
                    // quick-share row sits above the floating nav bar
                    // instead of being covered by it.
                    padding: const EdgeInsets.fromLTRB(12, 24, 12, 90),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      child: Column(
                        key: ValueKey(_currentIndex),
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          MusicRecommendationChip(
                            songTitle: currentItem.songTitle,
                            artist: currentItem.songArtist,
                          ),
                          const SizedBox(height: 10),
                          _CaptionBlock(item: currentItem),
                          const SizedBox(height: 12),
                          QuickShareRow(
                            destinations: widget.shareDestinations,
                            onDestinationTap: widget.onShareTap,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _PostHeader extends StatelessWidget {
  final SmartPostCampaign campaign;
  final int currentIndex;

  const _PostHeader({required this.campaign, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 16,
          backgroundColor: AppColors.divider,
          backgroundImage: AssetImage(campaign.authorAvatarUrl),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            // Updated _PostHeader in lib/widgets/post_card.dart — badge section only
            Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(10),
    image: const DecorationImage(
    image: AssetImage('assets/images/badge_background.png'),
    fit: BoxFit.cover,
    ),
    // Fallback tint shows through if the image has transparency,
    // keeping the pink/red brand color as a base layer.
    color: AppColors.badgeBackground,
    ),
    child: Row(
    mainAxisSize: MainAxisSize.min,
    children: [
    const Text('✨', style: TextStyle(fontSize: 9)),
    const SizedBox(width: 3),
    Text(campaign.badgeLabel, style: AppTextStyles.badgeLabel),
    ],
    ),
    ),
              const SizedBox(height: 3),
              Text(
                campaign.title,
                style: AppTextStyles.postTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        // Now dynamic — updates on every swipe via the parent's
        // onPageChanged -> setState -> rebuild chain.
        Text(
          '${currentIndex + 1} of ${campaign.items.length}',
          style: AppTextStyles.postCounter,
        ),
      ],
    );
  }
}

class _CaptionBlock extends StatelessWidget {
  final SmartPostItem item;

  const _CaptionBlock({required this.item});

  @override
  Widget build(BuildContext context) {
    final hashtagText = item.hashtags.join(' ');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item.captionIntro,
          style: AppTextStyles.captionBody,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Text(hashtagText, style: AppTextStyles.hashtag),
        const SizedBox(height: 6),
        Text(
          'Use my referral code: ${item.referralCode}',
          style: AppTextStyles.referralText,
        ),
        Text(
          'Use my referral link: ${item.referralLink}',
          style: AppTextStyles.referralText,
        ),
      ],
    );
  }
}