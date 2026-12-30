import 'package:flutter/material.dart';
import '../services/app_state.dart';
import 'dashboard_screen.dart';
import 'photos_screen.dart';
import 'stories_screen.dart';
import 'media_screen.dart';
import 'family_screen.dart';
import 'settings_screen.dart';

class HomeShell extends StatefulWidget {
  final AppState appState;
  const HomeShell({super.key, required this.appState});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  void _navigateTo(int tabIndex) {
    setState(() => _index = tabIndex);
  }

  void _openSettings() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SettingsScreen(appState: widget.appState),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.appState.s;

    final screens = [
      DashboardScreen(
        appState: widget.appState,
        onNavigate: _navigateTo,
        onOpenSettings: _openSettings,
      ),
      PhotosScreen(appState: widget.appState),
      StoriesScreen(appState: widget.appState),
      MediaScreen(appState: widget.appState),
      FamilyScreen(appState: widget.appState),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home_rounded),
            label: s.navHome,
          ),
          NavigationDestination(
            icon: const Icon(Icons.photo_library_outlined),
            selectedIcon: const Icon(Icons.photo_library_rounded),
            label: s.navPhotos,
          ),
          NavigationDestination(
            icon: const Icon(Icons.auto_stories_outlined),
            selectedIcon: const Icon(Icons.auto_stories_rounded),
            label: s.navStories,
          ),
          NavigationDestination(
            icon: const Icon(Icons.library_music_outlined),
            selectedIcon: const Icon(Icons.library_music_rounded),
            label: s.navMedia,
          ),
          NavigationDestination(
            icon: const Icon(Icons.family_restroom_outlined),
            selectedIcon: const Icon(Icons.family_restroom_rounded),
            label: s.navFamily,
          ),
        ],
      ),
    );
  }
}
