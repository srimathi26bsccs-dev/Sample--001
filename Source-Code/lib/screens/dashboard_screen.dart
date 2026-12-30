import 'package:flutter/material.dart';
import '../services/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class DashboardScreen extends StatelessWidget {
  final AppState appState;
  final void Function(int tabIndex) onNavigate;
  final VoidCallback onOpenSettings;

  const DashboardScreen({
    super.key,
    required this.appState,
    required this.onNavigate,
    required this.onOpenSettings,
  });

  @override
  Widget build(BuildContext context) {
    final s = appState.s;
    final prompt = appState.stories.isNotEmpty ? appState.stories.first : null;
    final savedStoriesCount =
        appState.stories.where((e) => e.answer.trim().isNotEmpty).length;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.favorite_rounded, color: AppTheme.accentRose, size: 28),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                s.appName,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: s.language,
            icon: const Icon(Icons.translate_rounded, size: 26),
            onPressed: () => appState.setLanguage(!appState.isTamil),
          ),
          IconButton(
            tooltip: s.settings,
            icon: const Icon(Icons.settings_rounded, size: 28),
            onPressed: onOpenSettings,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          // Warm hero banner
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                colors: [Color(0xFFD97706), Color(0xFFB45309)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryAmber.withAlpha(65),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s.greeting,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  s.subtitle,
                  style: const TextStyle(
                    color: Color(0xFFFFF3E4),
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Memory Summary Row
          Text(
            s.memorySummary,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              MemoryStatChip(
                icon: Icons.photo_library_rounded,
                value: '${appState.photos.length}',
                label: s.navPhotos,
                color: AppTheme.primaryAmber,
              ),
              const SizedBox(width: 10),
              MemoryStatChip(
                icon: Icons.auto_stories_rounded,
                value: '$savedStoriesCount',
                label: s.navStories,
                color: AppTheme.secondaryTeal,
              ),
              const SizedBox(width: 10),
              MemoryStatChip(
                icon: Icons.mic_rounded,
                value: '${appState.voiceNotes.length}',
                label: s.tabVoice,
                color: AppTheme.accentRose,
              ),
              const SizedBox(width: 10),
              MemoryStatChip(
                icon: Icons.groups_rounded,
                value: '${appState.familyMembers.length}',
                label: s.navFamily,
                color: const Color(0xFF4338CA),
              ),
            ],
          ),
          const SizedBox(height: 22),

          // Quick Actions Grid (large elderly-friendly buttons)
          Text(
            s.quickActions,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.25,
            children: [
              BigActionTile(
                icon: Icons.add_a_photo_rounded,
                label: s.addPhoto,
                color: AppTheme.primaryAmber,
                onTap: () => onNavigate(1),
              ),
              BigActionTile(
                icon: Icons.mic_rounded,
                label: s.recordVoice,
                color: AppTheme.accentRose,
                onTap: () => onNavigate(3),
              ),
              BigActionTile(
                icon: Icons.videocam_rounded,
                label: s.addVideo,
                color: AppTheme.secondaryTeal,
                onTap: () => onNavigate(3),
              ),
              BigActionTile(
                icon: Icons.music_note_rounded,
                label: s.playMusic,
                color: const Color(0xFF4338CA),
                onTap: () => onNavigate(3),
              ),
            ],
          ),
          const SizedBox(height: 22),

          // Today's Memory Prompt
          if (prompt != null) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.lightbulb_rounded,
                            color: AppTheme.primaryLight, size: 28),
                        const SizedBox(width: 8),
                        Text(
                          s.todayPrompt,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      appState.isTamil ? prompt.questionTa : prompt.questionEn,
                      style: const TextStyle(fontSize: 17, height: 1.4),
                    ),
                    const SizedBox(height: 14),
                    ElevatedButton.icon(
                      onPressed: () => onNavigate(2),
                      icon: const Icon(Icons.edit_note_rounded, size: 26),
                      label: Text(s.answerNow),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
          ],

          // Recent Memories
          Text(
            s.recentMemories,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          ...appState.photos.take(3).map(
                (photo) => Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: SizedBox(
                        width: 64,
                        height: 64,
                        child: MemoryPhotoPreview(
                          imagePath: photo.imagePath,
                          title: photo.title,
                          height: 64,
                        ),
                      ),
                    ),
                    title: Text(
                      photo.title,
                      style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(
                      '${photo.year} • ${photo.location}\n${photo.description}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 14),
                    ),
                    trailing: Icon(
                      photo.isFavorite ? Icons.favorite_rounded : Icons.chevron_right_rounded,
                      color: photo.isFavorite ? AppTheme.accentRose : null,
                    ),
                    onTap: () => onNavigate(1),
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
