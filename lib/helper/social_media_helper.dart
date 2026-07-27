import 'package:url_launcher/url_launcher.dart';

enum SocialPlatform { instagram, facebook, messenger, whatsapp }



class SocialShareHelper {
  static Future<void> launchPlatformApp({
    required SocialPlatform platform,
    required String textToShare,
    String? mediaUrl,
  }) async {
    final encodedText = Uri.encodeComponent(textToShare);
    Uri targetUri;

    switch (platform) {
      case SocialPlatform.whatsapp:
      // Native scheme for WhatsApp directly with text payload
        targetUri = Uri.parse('whatsapp://send?text=$encodedText');
        break;

      case SocialPlatform.instagram:
      // Opens Instagram Stories or Direct app intent
        targetUri = Uri.parse('instagram://app');
        break;

      case SocialPlatform.facebook:
      // Opens Facebook application feed/share flow
        targetUri = Uri.parse('fb://facewebmodal/f?href=https://facebook.com');
        break;

      case SocialPlatform.messenger:
      // Opens Facebook Messenger
        targetUri = Uri.parse('fb-messenger://share');
        break;
    }

    try {
      if (await canLaunchUrl(targetUri)) {
        await launchUrl(targetUri, mode: LaunchMode.externalApplication);
      } else {
        // Fallback to web browser URL if app is not installed
        _launchWebFallback(platform, encodedText);
      }
    } catch (e) {
      print('Could not launch platform app: $e');
    }
  }

  static Future<void> _launchWebFallback(
      SocialPlatform platform,
      String encodedText,
      ) async {
    Uri webUri;
    switch (platform) {
      case SocialPlatform.whatsapp:
        webUri = Uri.parse('https://api.whatsapp.com/send?text=$encodedText');
        break;
      case SocialPlatform.instagram:
        webUri = Uri.parse('https://www.instagram.com/');
        break;
      case SocialPlatform.facebook:
        webUri = Uri.parse('https://www.facebook.com/sharer/sharer.php');
        break;
      case SocialPlatform.messenger:
        webUri = Uri.parse('https://www.messenger.com/');
        break;
    }
    await launchUrl(webUri, mode: LaunchMode.externalApplication);
  }
}