# FADWA Brand Kit v1.0 — فَدوة
Connect Your World · تواصل يجمعنا

Original visual identity and design system for the FADWA messaging app (Flutter, Android + iOS).

## Contents
| Folder | What is inside |
|---|---|
| BRAND-GUIDELINES/ | brand-guidelines.pdf (11 pages, AR/EN) + logo-usage, color-system, typography PDFs |
| LOGO/ | SVG (outlined text, no font needed) + transparent PNG. `LIGHT/` = for light backgrounds, `DARK/` = for dark backgrounds, `MONOCHROME/` = black/white. Variants: primary, horizontal EN/AR, vertical EN/AR, symbol, icon-small (24 px-safe), splash |
| APP-ICONS/ | Android mipmaps + adaptive icon XML, iOS AppIcon.appiconset (+Contents.json), Windows PNGs + .ico |
| ICONS/ | 40 icons: SVG (24 grid, 1.75 stroke) + PNG 96 px |
| TYPOGRAPHY/ | MAGNET/ (your trial files, unmodified) and FALLBACK/ (Inter OFL, DejaVu Sans) |
| COLORS/ | color-palette.json (HEX+RGB+contrast), design-tokens.json, theme-light/dark.json, fadwa-colors.css |
| UI-KIT/ | 20 screens × Light/Dark × Arabic(RTL)/English(LTR) = 80 PNG @2x; SOURCE-HTML/ = editable HTML for every screen |
| FLUTTER/ | ThemeData, colors extension, typography, tokens, haptics, pubspec snippet, launcher-icon & native-splash configs, assets |
| STICKERS/ | 12 original stickers (SVG+PNG) + manifest.json |
| WALLPAPERS/ | 3 chat wallpapers (SVG+PNG 1080×2340) |
| PREVIEWS/ | Overview sheets |
| LICENSES/ | Font + asset license notes |

## Quick start (Flutter)
See FLUTTER/README.md.

## Important notes
- **Magnet is a Trial font.** Verify embedding / commercial distribution rights before release (LICENSES/MAGNET-TRIAL-NOTICE.md). Fallback fonts are free to embed.
- Arabic name: the brief used both «فَدوة» and «فَدوى». The kit uses **فَدوة**; to switch, change the wordmark text in UI-KIT/SOURCE-HTML and regenerate the Arabic logos.
- The "iOS 27 Visual Direction" is an original interpretation (glass, floating bars, soft radii); no Apple assets are used.
- The Flutter files were written to the current Flutter 3.x API but were not compiled here (no Flutter SDK in the build environment) — run `flutter analyze` after integrating.
- Do a trademark search before launch.
