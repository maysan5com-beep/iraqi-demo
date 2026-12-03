import 'package:flutter/material.dart';
import 'fadwa_colors.dart';
import 'fadwa_typography.dart';

class FadwaTheme {
  static ThemeData light({bool arabic = false}) => _build(Brightness.light, arabic);
  static ThemeData dark({bool arabic = false}) => _build(Brightness.dark, arabic);

  static ThemeData _build(Brightness b, bool arabic) {
    final d = b == Brightness.dark;
    final x = d ? FadwaColors.dark : FadwaColors.light;
    final bg = d ? FadwaPalette.bgDark : FadwaPalette.bgLight;
    final sf = d ? FadwaPalette.surfaceDark : FadwaPalette.surfaceLight;
    final t1 = d ? FadwaPalette.textDark : FadwaPalette.textLight;
    final scheme = ColorScheme(
      brightness: b,
      primary: d ? FadwaPalette.primaryLight : FadwaPalette.primary,
      onPrimary: d ? FadwaPalette.bgDark : Colors.white,
      secondary: x.secondary,
      onSecondary: d ? FadwaPalette.bgDark : Colors.white,
      error: d ? FadwaPalette.errorDark : FadwaPalette.errorLight,
      onError: Colors.white,
      surface: sf,
      onSurface: t1,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: bg,
      fontFamily: FadwaText.family,
      textTheme: FadwaText.textTheme(t1, x.textSecondary, arabic: arabic),
      extensions: [x],
      dividerColor: x.border,
      appBarTheme: AppBarTheme(backgroundColor: bg, foregroundColor: t1, elevation: 0, scrolledUnderElevation: 0),
      cardTheme: CardThemeData(color: sf, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: BorderSide(color: x.border))),
      inputDecorationTheme: InputDecorationTheme(
        filled: true, fillColor: x.surfaceAlt,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)))),
      navigationBarTheme: NavigationBarThemeData(backgroundColor: x.glass, indicatorColor: scheme.primary.withValues(alpha: 0.14), elevation: 0),
      pageTransitionsTheme: const PageTransitionsTheme(builders: {
        TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      }),
    );
  }
}
