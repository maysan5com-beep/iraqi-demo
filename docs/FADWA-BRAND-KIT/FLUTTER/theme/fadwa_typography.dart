import 'package:flutter/material.dart';

/// Magnet (trial) with licensed-safe fallbacks. See TYPOGRAPHY/ and LICENSES/.
class FadwaText {
  static const family = 'Magnet';
  static const fallback = ['Inter', 'DejaVu Sans'];

  static TextStyle _s(double size, double lh, FontWeight w, Color c, {double ls = 0}) =>
      TextStyle(fontFamily: family, fontFamilyFallback: fallback, fontSize: size, height: lh / size, fontWeight: w, color: c, letterSpacing: ls);

  /// Arabic: display 34/46 Black, heading 22/32 Bold, body 16/26 Regular, caption 12/18 Medium.
  /// English: display 34/40 Bold, heading 22/28 Bold, body 16/24 Regular, caption 12/16 Medium.
  static TextTheme textTheme(Color primary, Color secondary, {bool arabic = false}) {
    final d = arabic ? 46.0 : 40.0, h = arabic ? 32.0 : 28.0, b = arabic ? 26.0 : 24.0, c = arabic ? 18.0 : 16.0;
    return TextTheme(
      displayLarge: _s(34, d, arabic ? FontWeight.w900 : FontWeight.w700, primary, ls: arabic ? 0 : -0.5),
      headlineMedium: _s(22, h, FontWeight.w700, primary),
      titleMedium: _s(17, h - 4, FontWeight.w500, primary),
      bodyLarge: _s(16, b, FontWeight.w400, primary),
      bodyMedium: _s(14, b - 4, FontWeight.w400, secondary),
      labelLarge: _s(15, 20, FontWeight.w700, primary),
      labelSmall: _s(12, c, FontWeight.w500, secondary, ls: arabic ? 0 : 0.2),
    );
  }
}
