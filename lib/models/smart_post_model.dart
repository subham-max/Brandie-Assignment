/// A "campaign" wraps a set of alternate content pieces the user can
/// swipe between and choose to share — same author/badge/title, but
/// each item has its own image, caption, hashtags, and music pick.
class SmartPostCampaign {
  final String id;
  final String authorAvatarUrl;
  final String badgeLabel;
  final String title;
  final List<SmartPostItem> items;

  const SmartPostCampaign({
    required this.id,
    required this.authorAvatarUrl,
    required this.badgeLabel,
    required this.title,
    required this.items,
  });
}

/// One swipeable content variant within a campaign.
class SmartPostItem {
  final String imageUrl;
  final String songTitle;
  final String songArtist;
  final String captionIntro;
  final List<String> hashtags;
  final String referralCode;
  final String referralLink;

  const SmartPostItem({
    required this.imageUrl,
    required this.songTitle,
    required this.songArtist,
    required this.captionIntro,
    required this.hashtags,
    required this.referralCode,
    required this.referralLink,
  });
}

class ShareDestination {
  final String id;
  final String iconAsset;
  final String label;

  const ShareDestination({
    required this.id,
    required this.iconAsset,
    required this.label,
  });
}