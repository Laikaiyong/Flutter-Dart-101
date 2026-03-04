import 'package:flutter/material.dart';
import 'package:flutter101/src/ui/pages/spark_home_page.dart';
import 'package:google_fonts/google_fonts.dart';

class SparkSwipeApp extends StatelessWidget {
  const SparkSwipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = GoogleFonts.spaceGroteskTextTheme();

    return MaterialApp(
      title: 'SparkSwipe',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        textTheme: textTheme,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF5A7A),
          secondary: const Color(0xFF38BDF8),
          tertiary: const Color(0xFFF59E0B),
          brightness: Brightness.light,
        ),
      ),
      home: const SparkHomePage(),
    );
  }
}
