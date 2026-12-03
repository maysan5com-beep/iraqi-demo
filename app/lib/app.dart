import 'package:flutter/material.dart';
import 'features/home/home_screen.dart';

class IraqiApp extends StatelessWidget {
  const IraqiApp({super.key});

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF087F5B);
    return MaterialApp(
      title: 'عراقي IRAQI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: green, brightness: Brightness.light),
        scaffoldBackgroundColor: const Color(0xFFF5F7F6),
        appBarTheme: const AppBarTheme(backgroundColor: Colors.white, foregroundColor: Color(0xFF173D32), elevation: 0),
        fontFamily: 'Roboto',
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF19A77A), brightness: Brightness.dark),
        fontFamily: 'Roboto',
      ),
      home: const Directionality(textDirection: TextDirection.rtl, child: HomeScreen()),
    );
  }
}
