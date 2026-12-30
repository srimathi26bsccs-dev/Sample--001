import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../services/app_state.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  final AppState appState;
  const SettingsScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appState,
      builder: (context, _) {
        final s = appState.s;
        return Scaffold(
          appBar: AppBar(title: Text(s.settingsTitle)),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Language
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.language,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 12),
                      SegmentedButton<bool>(
                        segments: const [
                          ButtonSegment(value: false, label: Text('English')),
                          ButtonSegment(value: true, label: Text('தமிழ் (Tamil)')),
                        ],
                        selected: {appState.isTamil},
                        onSelectionChanged: (set) => appState.setLanguage(set.first),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Elderly-friendly display controls
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${s.textSize}: ${(appState.fontScale * 100).round()}%',
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                      ),
                      Slider(
                        value: appState.fontScale,
                        min: 0.95,
                        max: 1.45,
                        divisions: 10,
                        label: '${(appState.fontScale * 100).round()}%',
                        onChanged: appState.setFontScale,
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(s.darkMode, style: const TextStyle(fontWeight: FontWeight.w700)),
                        value: appState.isDarkMode,
                        onChanged: appState.toggleDarkMode,
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(s.highContrast,
                            style: const TextStyle(fontWeight: FontWeight.w700)),
                        value: appState.highContrast,
                        onChanged: appState.toggleHighContrast,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Offline storage, backup & privacy
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.security_rounded, color: AppTheme.secondaryTeal),
                          const SizedBox(width: 8),
                          Text(s.offlineStorage,
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(s.localOnly, style: const TextStyle(fontWeight: FontWeight.w700)),
                        subtitle: const Text('All memories are stored offline on this device.'),
                        value: appState.localOnlyMode,
                        onChanged: appState.toggleLocalOnly,
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(s.privacyLock,
                            style: const TextStyle(fontWeight: FontWeight.w700)),
                        subtitle: const Text('Keep personal family memories private.'),
                        value: appState.vaultPinEnabled,
                        onChanged: appState.toggleVaultPin,
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton.icon(
                        onPressed: () {
                          final backupJson =
                              const JsonEncoder.withIndent('  ').convert(appState.toBackupMap());
                          Share.share(backupJson, subject: 'Memory Lane Elders Backup');
                        },
                        icon: const Icon(Icons.backup_rounded),
                        label: Text(s.exportBackup),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
