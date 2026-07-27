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

## Assumptions and custom improvements
- The Figma file did not define every interaction and state, so I used best judgment to implement a smooth loading-to-ready transition and a share-preparing experience.
- Since no backend or API was provided, the app uses local mock data from the data layer rather than live content.
- I chose a floating bottom navigation bar that overlaps the post image to make the content feel more immersive and editorial, which I believe fits the app’s visual direction better than a conventional tab bar.

## Notes
- The project is intentionally demo-oriented and uses local assets and mock content.
- If you want, the next step could be to connect it to real content, add state management, or extend the sharing flow.
