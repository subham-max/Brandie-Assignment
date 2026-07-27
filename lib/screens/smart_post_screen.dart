import 'package:flutter/material.dart';
import '../data/mock_post.dart';
import '../helper/social_media_helper.dart';
import '../models/smart_post_model.dart';
import '../theme/app_colors.dart';
import '../widgets/top_nav_bar.dart';
import '../widgets/smart_post_tabs.dart';
import '../widgets/post_card.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/share_preparing_dialog.dart';
import '../widgets/loading_state_view.dart';

enum SmartPostLoadState { loading, ready }

class SmartPostScreen extends StatefulWidget {
  const SmartPostScreen({super.key});

  @override
  State<SmartPostScreen> createState() => _SmartPostScreenState();
}

class _SmartPostScreenState extends State<SmartPostScreen> {
  SmartPostLoadState _loadState = SmartPostLoadState.loading;
  String _activeTab = 'Smart Post';

  void _handleLoadComplete() {
    if (!mounted) return;
    setState(() => _loadState = SmartPostLoadState.ready);
  }

  /// Helper method to convert ShareDestination IDs to SocialPlatform enum values
  SocialPlatform _getPlatformFromId(String id) {
    switch (id) {
      case 'instagram':
        return SocialPlatform.instagram;
      case 'facebook':
      case 'facebook_blue':
        return SocialPlatform.facebook;
      case 'facebook_messenger':
        return SocialPlatform.messenger;
      case 'whatsapp':
      case 'whatsapp_business':
        return SocialPlatform.whatsapp;
      default:
        return SocialPlatform.instagram; // Default fallback
    }
  }

  Future<void> _handleShareTap(ShareDestination destination) async {
    // Map the destination.id string to the SocialPlatform enum
    final platform = _getPlatformFromId(destination.id);

    await SharePreparingDialog.show(
      context,
      platform: platform,
      textToShare: '', // Pass caption text here if available
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Shared to ${destination.label}'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.primaryMintDark,
        duration: const Duration(seconds: 2),
      ),
    );
  }



  @override
  Widget build(BuildContext context) {
    // NOTE: no Scaffold.bottomNavigationBar here anymore — the nav
    // bar is deliberately placed inside the Stack below, floating
    // over the post image, per the "nav overlaps image" requirement.
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            TopNavBar(onCameraTap: () {}),
            const SizedBox(height: 4),
            SmartPostTabs(
              activeTab: _activeTab,
              onTabSelected: (tab) => setState(() => _activeTab = tab),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Stack(
                children: [
                  // Full-bleed content layer — the post card image
                  // fills this entire Stack, running underneath where
                  // the nav bar sits.
                  // SmartPostScreen.dart

                  Positioned.fill(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 500),
                      transitionBuilder: (child, animation) {
                        // Use FadeTransition alone — scale transitions break shader textures mid-animation
                        return FadeTransition(
                          opacity: animation,
                          child: child,
                        );
                      },
                      child: _loadState == SmartPostLoadState.loading
                          ? LoadingStateView(
                        key: const ValueKey('loading'),
                        onComplete: _handleLoadComplete,
                      )
                          : PostCard(
                        key: const ValueKey('ready'),
                        campaign: MockPosts.campaign,
                        shareDestinations: MockPosts.shareDestinations,
                        onShareTap: _handleShareTap,
                      ),
                    ),
                  ),

                  // Nav bar floats on top, bottom-aligned, transparent
                  // background — overlaps the image directly.
                  if (_loadState == SmartPostLoadState.ready)
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 300),
                        opacity: 1,
                        child: const BottomNavBar(),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}