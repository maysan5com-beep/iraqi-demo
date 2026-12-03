import 'package:flutter/animation.dart';
import 'package:flutter/services.dart';

class FadwaRadius { static const xs = 6.0, sm = 10.0, md = 14.0, lg = 20.0, xl = 28.0, bubble = 20.0, bubbleTail = 6.0; }
class FadwaSpace { static const xs = 4.0, sm = 8.0, md = 12.0, lg = 16.0, xl = 24.0, xxl = 32.0; }
class FadwaMotion {
  static const fast = Duration(milliseconds: 120), base = Duration(milliseconds: 220), slow = Duration(milliseconds: 360);
  static const standard = Cubic(0.2, 0.0, 0.0, 1.0), emphasized = Cubic(0.3, 0.0, 0.1, 1.0);
}
/// Haptic feedback map (matches design-tokens.json "haptics").
class FadwaHaptics {
  static Future<void> tap() => HapticFeedback.selectionClick();
  static Future<void> send() => HapticFeedback.lightImpact();
  static Future<void> longPress() => HapticFeedback.mediumImpact();
  static Future<void> error() => HapticFeedback.heavyImpact();
}
