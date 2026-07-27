# Brandie Smart Posts

This Flutter app is a UI prototype for a Smart Posts experience inspired by the provided Figma design. It includes a campaign-style post preview, animated loading states, social sharing destinations, and a polished mobile-first layout built with mock content.

## How to run the project

### Requirements
- Flutter SDK 3.12.2 or newer
- An emulator or physical device connected

### Steps
1. Open the project folder:
   ```bash
   cd Brandie-Assignment
   ```
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Run the app:
   ```bash
   flutter run
   ```

If you are running on iOS and the CocoaPods dependencies are not yet installed, use:
```bash
cd ios && pod install && cd ..
```

## Figma reference
- [Smart Posts Feature](https://www.figma.com/design/pba5xdsRMWFWWtxThfAnnw/Smart-Posts-Feature?node-id=157-1475&t=qWHe8qtqb0cdHxXy-0)

## Project structure
lib/
├── theme/ # Colors, text styles, and ThemeData
├── models/ # SmartPostCampaign, SmartPostItem, ShareDestination
├── data/ # Mock campaign + share destination data
├── screens/ # SmartPostScreen (top-level state machine)
└── widgets/ # Reusable UI pieces (PostCard, carousel, nav, dialogs, etc.)

## Assumptions and custom improvements
- The Figma file did not define every interaction and state, so I used best judgment to implement a smooth loading-to-ready transition and a share-preparing experience.
- Since no backend or API was provided, the app uses local mock data from the data layer rather than live content.
- I chose a floating bottom navigation bar that overlaps the post image to make the content feel more immersive and editorial, which I believe fits the app's visual direction better than a conventional tab bar.
- The Figma design specifies "Oriflame Sans 2.0," a private brand font not available to me. I substituted Google Fonts' "Inter" as the closest open-source match in proportions and weight. Swapping in the real font later only requires updating the theme's text style definitions.
- The design's swipeable carousel ties a different image, caption, hashtag set, and music recommendation to each position — I modeled this as a single "campaign" containing multiple content variants, rather than one post with interchangeable photos, since the content is clearly meant to change together.
- Quick-share destinations were adapted from the Figma's icon set to better reflect how direct sellers actually share with customers (adding WhatsApp, WhatsApp Business, and Telegram alongside Instagram, Facebook, and TikTok), since these are the most common channels for peer-to-peer product sharing in this business model.

## Notes
- The project is intentionally demo-oriented and uses local assets and mock content.
- If you want, the next step could be to connect it to real content, add state management, or extend the sharing flow.

## Notes
- The project is intentionally demo-oriented and uses local assets and mock content.
- If you want, the next step could be to connect it to real content, add state management, or extend the sharing flow.
