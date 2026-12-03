import 'package:flutter/material.dart';

/// FADWA brand constants (generated from COLORS/design-tokens.json).
class FadwaPalette {
  static const primary = Color(0xFF5B3DF5);
  static const primaryDark = Color(0xFF4527D6);
  static const primaryLight = Color(0xFF8C75FF);
  static const secondary = Color(0xFF0E9F9A);
  static const accent = Color(0xFFFFB020);
  static const gradientStart = Color(0xFF5B3DF5);
  static const gradientEnd = Color(0xFF8C5BFF);
  static const brandGradient = LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [gradientStart, gradientEnd]);
  static const bgLight = Color(0xFFF5F6FB);
  static const surfaceLight = Color(0xFFFFFFFF);
  static const textLight = Color(0xFF12142B);
  static const errorLight = Color(0xFFE5484D);
  static const bgDark = Color(0xFF0B0D17);
  static const surfaceDark = Color(0xFF141728);
  static const textDark = Color(0xFFF2F3FA);
  static const errorDark = Color(0xFFFF6B70);
}

@immutable
class FadwaColors extends ThemeExtension<FadwaColors> {
  const FadwaColors({required this.surfaceAlt, required this.border, required this.accent, required this.success, required this.warning, required this.bubbleOut, required this.bubbleOutText, required this.bubbleIn, required this.bubbleInText, required this.textSecondary, required this.secondary, required this.glass, required this.glassBorder});
  final Color surfaceAlt;
  final Color border;
  final Color accent;
  final Color success;
  final Color warning;
  final Color bubbleOut;
  final Color bubbleOutText;
  final Color bubbleIn;
  final Color bubbleInText;
  final Color textSecondary;
  final Color secondary;
  final Color glass;
  final Color glassBorder;

  @override
  FadwaColors copyWith({Color? surfaceAlt, Color? border, Color? accent, Color? success, Color? warning, Color? bubbleOut, Color? bubbleOutText, Color? bubbleIn, Color? bubbleInText, Color? textSecondary, Color? secondary, Color? glass, Color? glassBorder}) => FadwaColors(surfaceAlt: surfaceAlt ?? this.surfaceAlt, border: border ?? this.border, accent: accent ?? this.accent, success: success ?? this.success, warning: warning ?? this.warning, bubbleOut: bubbleOut ?? this.bubbleOut, bubbleOutText: bubbleOutText ?? this.bubbleOutText, bubbleIn: bubbleIn ?? this.bubbleIn, bubbleInText: bubbleInText ?? this.bubbleInText, textSecondary: textSecondary ?? this.textSecondary, secondary: secondary ?? this.secondary, glass: glass ?? this.glass, glassBorder: glassBorder ?? this.glassBorder);

  @override
  FadwaColors lerp(ThemeExtension<FadwaColors>? other, double t) {
    if (other is! FadwaColors) return this;
    return FadwaColors(surfaceAlt: Color.lerp(surfaceAlt, other.surfaceAlt, t)!, border: Color.lerp(border, other.border, t)!, accent: Color.lerp(accent, other.accent, t)!, success: Color.lerp(success, other.success, t)!, warning: Color.lerp(warning, other.warning, t)!, bubbleOut: Color.lerp(bubbleOut, other.bubbleOut, t)!, bubbleOutText: Color.lerp(bubbleOutText, other.bubbleOutText, t)!, bubbleIn: Color.lerp(bubbleIn, other.bubbleIn, t)!, bubbleInText: Color.lerp(bubbleInText, other.bubbleInText, t)!, textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!, secondary: Color.lerp(secondary, other.secondary, t)!, glass: Color.lerp(glass, other.glass, t)!, glassBorder: Color.lerp(glassBorder, other.glassBorder, t)!);
  }

  static const light = FadwaColors(surfaceAlt: Color(0xFFECEEF7), border: Color(0xFFE1E4F0), accent: Color(0xFFFFB020), success: Color(0xFF1E9E5A), warning: Color(0xFFF59E0B), bubbleOut: Color(0xFF5B3DF5), bubbleOutText: Color(0xFFFFFFFF), bubbleIn: Color(0xFFFFFFFF), bubbleInText: Color(0xFF12142B), textSecondary: Color(0xFF565B7A), secondary: Color(0xFF0E9F9A), glass: Color(0x9EFFFFFF), glassBorder: Color(0xB3FFFFFF));
  static const dark = FadwaColors(surfaceAlt: Color(0xFF1C2038), border: Color(0xFF2A2F4D), accent: Color(0xFFFFC247), success: Color(0xFF3DD68C), warning: Color(0xFFFFB84D), bubbleOut: Color(0xFF5B3DF5), bubbleOutText: Color(0xFFFFFFFF), bubbleIn: Color(0xFF1C2038), bubbleInText: Color(0xFFF2F3FA), textSecondary: Color(0xFFA3A8C6), secondary: Color(0xFF3CC9C3), glass: Color(0x99141728), glassBorder: Color(0x14FFFFFF));
}

extension FadwaColorsX on BuildContext {
  FadwaColors get fadwa => Theme.of(this).extension<FadwaColors>()!;
}
