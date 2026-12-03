import 'package:flutter/material.dart';
import 'features/home/home_screen.dart';
import 'theme/fadwa_theme.dart';

class FadwaApp extends StatelessWidget {
  const FadwaApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'فَدوة FADWA',
    debugShowCheckedModeBanner: false,
    theme: FadwaTheme.light(arabic: true),
    darkTheme: FadwaTheme.dark(arabic: true),
    themeMode: ThemeMode.system,
    home: const Directionality(textDirection: TextDirection.rtl, child: HomeScreen()),
  );
}
