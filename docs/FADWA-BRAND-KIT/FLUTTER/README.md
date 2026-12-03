# Integrating FADWA into Flutter
1. Copy `theme/*.dart` to `lib/theme/`. Copy `assets/` into your project. Copy font files from `../TYPOGRAPHY/MAGNET` and `../TYPOGRAPHY/FALLBACK` to `assets/fonts/`.
2. Merge `pubspec-snippet.yaml` into `pubspec.yaml`; run `flutter pub get`.
3. App icon + splash: put `flutter_launcher_icons.yaml` and `flutter_native_splash.yaml` in the project root, then
   `dart run flutter_launcher_icons` and `dart run flutter_native_splash:create`.
   (Ready-made native icon sets are also in `../APP-ICONS`.)
4. Use the theme:
```dart
MaterialApp(
  theme: FadwaTheme.light(arabic: true),
  darkTheme: FadwaTheme.dark(arabic: true),
  themeMode: ThemeMode.system,
  locale: const Locale('ar'), // RTL handled by Flutter localization
);
```
5. Brand colors/bubbles: `context.fadwa.bubbleOut`, `FadwaPalette.brandGradient`. Icons: `SvgPicture.asset('assets/icons/chats.svg', colorFilter: ColorFilter.mode(color, BlendMode.srcIn))`. Haptics: `FadwaHaptics.send()`.
Use the glass look sparingly (tab bar, input bar, call controls) with `BackdropFilter(ImageFilter.blur(sigmaX: 24, sigmaY: 24))`.
