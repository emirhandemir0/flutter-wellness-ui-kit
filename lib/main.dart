import 'package:flutter/material.dart';
import 'models/wellness_models.dart';
import 'screens/dashboard_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/rom_tracker_screen.dart';

void main() {
  runApp(const WellnessApp());
}

class WellnessApp extends StatefulWidget {
  const WellnessApp({super.key});

  @override
  State<WellnessApp> createState() => _WellnessAppState();
}

class _WellnessAppState extends State<WellnessApp> {
  int _selectedIndex = 0;

  final List<ExerciseSession> _sessions = const [
    ExerciseSession(
      title: 'Diz Mobilite & Kontrollü Squat',
      category: 'Mobilite',
      repetitions: 12,
      formScore: 91,
      completed: true,
    ),
    ExerciseSession(
      title: 'Masa Başı Boyun & Omuz Esneme',
      category: 'Esneme',
      repetitions: 8,
      formScore: 86,
      completed: true,
    ),
    ExerciseSession(
      title: 'Tek Ayak Denge Pratiği',
      category: 'Denge',
      repetitions: 6,
      formScore: 82,
      completed: false,
    ),
  ];

  final List<RomEntry> _romEntries = [
    RomEntry(
      jointName: 'Diz Fleksiyonu',
      angleDegrees: 95,
      recordedAt: DateTime(2026, 11, 20),
    ),
    RomEntry(
      jointName: 'Diz Fleksiyonu',
      angleDegrees: 112,
      recordedAt: DateTime(2026, 12, 1),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final screens = [
      DashboardScreen(sessions: _sessions, romEntries: _romEntries),
      RomTrackerScreen(
        entries: _romEntries,
        onAddEntry: (entry) => setState(() => _romEntries.add(entry)),
      ),
      const GuideScreen(),
    ];

    return MaterialApp(
      title: 'Wellness & ROM UI Kit',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF1A5276),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Wellness & ROM Kit'),
          backgroundColor: const Color(0xFF1A5276),
          foregroundColor: Colors.white,
        ),
        body: screens[_selectedIndex],
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (idx) => setState(() => _selectedIndex = idx),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.dashboard_outlined), label: 'Özet'),
            NavigationDestination(icon: Icon(Icons.straighten), label: 'ROM Takip'),
            NavigationDestination(icon: Icon(Icons.menu_book_outlined), label: 'Rehber'),
          ],
        ),
      ),
    );
  }
}
