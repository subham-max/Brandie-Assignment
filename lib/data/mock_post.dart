import '../models/smart_post_model.dart';

class MockPosts {
  MockPosts._();

  static const SmartPostCampaign campaign = SmartPostCampaign(
    id: 'campaign_1',
    authorAvatarUrl: 'assets/images/Profile.png',
    badgeLabel: 'Ready to share',
    title: 'High-converting in Oriflame Community',
    items: [
      SmartPostItem(
        imageUrl: 'assets/images/Image-1.jpg',
        songTitle: 'Bad Habits',
        songArtist: 'Ed Sheeran',
        captionIntro:
        '💄 Elevate your beauty with the Giordani Gold - Eternal Glow '
            "Lipstick SPF 25! This luxurious creamy lipstick doesn't just "
            'promise rich pigments but brings you the benefits of hyaluronic '
            'acid and collagen-boosting peptides too. Pamper your lips with '
            'care while enjoying a long-lasting, luminous matte colour. 💋✨',
        hashtags: ['#Oriflame', '#GiordaniGold', '#LipCareGoals'],
        referralCode: 'UK-AMANDA3012',
        referralLink: 'www.oriflame.com/giordani/amada3012',
      ),
      SmartPostItem(
        imageUrl: 'assets/images/Image-2.jpg',
        songTitle: 'Unstoppable',
        songArtist: 'Sia',
        captionIntro:
        '✨ Experience the elegance of Eclat Amour—a fragrance that '
            'captures the essence of romance and sophistication. Let every '
            'spritz wrap you in timeless charm and effortless allure. 💕',
        hashtags: ['#EclatAmour', '#TimelessElegance'],
        referralCode: 'UK-AMANDA3012',
        referralLink: 'www.oriflame.com/giordani/amada3012',
      ),
      SmartPostItem(
        imageUrl: 'assets/images/Image-3.jpg',
        songTitle: 'Vogue',
        songArtist: 'Madonna',
        captionIntro:
        'Unlock the power of bold, beautiful lashes! With WonderLash '
            'Mascara, get ultimate length, volume, and definition for a '
            'stunning, eye-catching look. One swipe is all it takes! 💖',
        hashtags: ['#WonderLash', '#LashesForDays'],
        referralCode: 'UK-AMANDA3012',
        referralLink: 'www.oriflame.com/giordani/amada3012',
      ),
    ],
  );

  static const List<ShareDestination> shareDestinations = [
    ShareDestination(
      id: 'instagram',
      iconAsset: 'assets/icons/instagram.png',
      label: 'Instagram',
    ),
    ShareDestination(
      id: 'facebook_blue',
      iconAsset: 'assets/icons/facebook_blue_border.png',
      label: 'facebook blue border',
    ),
    ShareDestination(
      id: 'facebook_messenger',
      iconAsset: 'assets/icons/facebook_messenger.png',
      label: 'facebook messenger',
    ),
    ShareDestination(
      id: 'whatsapp',
      iconAsset: 'assets/icons/watsapp.png',
      label: 'WhatsApp',
    ),
    ShareDestination(
      id: 'whatsapp_business',
      iconAsset: 'assets/icons/watsapp_business.png',
      label: 'WhatsApp Business',
    ),
    ShareDestination(
      id: 'facebook',
      iconAsset: 'assets/icons/facebook.png',
      label: 'Facebook',
    ),
    ShareDestination(
      id: 'telegram',
      iconAsset: 'assets/icons/telegram.png',
      label: 'Telegram',
    ),
    ShareDestination(
      id: 'tiktok',
      iconAsset: 'assets/icons/tiktok.png',
      label: 'TikTok',
    ),
  ];
}