import 'package:flutter/material.dart';
import 'package:flutter_pemula_project/view/home_page.dart';
import 'package:google_fonts/google_fonts.dart';

class SubmissionApp extends StatelessWidget {
  const SubmissionApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seedColor = Color(0xFFFF6B47);
    const surfaceColor = Color(0xFFFAF6F1);
    const onSurfaceColor = Color(0xFF1F1B16);

    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: seedColor,
          brightness: Brightness.light,
        ).copyWith(
          primary: seedColor,
          onPrimary: Colors.white,
          surface: surfaceColor,
          onSurface: onSurfaceColor,
          surfaceContainerHighest: const Color(0xFFFFFFFF),
        );

    final baseTextTheme = GoogleFonts.plusJakartaSansTextTheme().apply(
      bodyColor: onSurfaceColor,
      displayColor: onSurfaceColor,
    );

    return MaterialApp(
      title: 'GoogleSpaces',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: surfaceColor,
        textTheme: baseTextTheme,
        splashColor: seedColor.withValues(alpha: 0.08),
        highlightColor: seedColor.withValues(alpha: 0.04),
        appBarTheme: AppBarTheme(
          backgroundColor: surfaceColor,
          foregroundColor: onSurfaceColor,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: false,
          titleTextStyle: GoogleFonts.plusJakartaSans(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: onSurfaceColor,
            letterSpacing: -0.2,
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}
