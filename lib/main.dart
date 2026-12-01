import 'package:flutter/material.dart';

import 'providers/task_provider.dart';
import 'screens/home_screen.dart';

/// Application entry point.
/// Configures a soft, aesthetic academic stationery theme with warm ivory surfaces,
/// deep slate-navy ink tones, and subtle gold highlights.
void main() {
  runApp(const TanglawTaskApp());
}

class TanglawTaskApp extends StatefulWidget {
  const TanglawTaskApp({super.key});

  @override
  State<TanglawTaskApp> createState() => _TanglawTaskAppState();
}

class _TanglawTaskAppState extends State<TanglawTaskApp> {
  // Single shared instance of TaskProvider persisted across widget rebuilds.
  final TaskProvider _taskProvider = TaskProvider();

  @override
  void dispose() {
    _taskProvider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const warmPaperBg = Color(0xFFF8F7F4);
    const deepSlateInk = Color(0xFF1E293B);
    const softGoldAccent = Color(0xFFD97706);

    return MaterialApp(
      title: 'TanglawTask',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: warmPaperBg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: deepSlateInk,
          primary: deepSlateInk,
          secondary: softGoldAccent,
          surface: warmPaperBg,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
          foregroundColor: deepSlateInk,
        ),
        chipTheme: ChipThemeData(
          backgroundColor: Colors.white,
          selectedColor: deepSlateInk,
          labelStyle: const TextStyle(fontSize: 13),
          secondaryLabelStyle: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: Colors.grey.shade300),
          ),
        ),
      ),
      home: HomeScreen(provider: _taskProvider),
    );
  }
}
