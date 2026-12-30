import 'dart:async';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';
import '../models/memory_models.dart';
import '../services/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class MediaScreen extends StatefulWidget {
  final AppState appState;
  const MediaScreen({super.key, required this.appState});

  @override
  State<MediaScreen> createState() => _MediaScreenState();
}

class _MediaScreenState extends State<MediaScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final ImagePicker _picker = ImagePicker();

  // Voice recording timer state
  bool _isRecording = false;
  int _recordSeconds = 0;
  Timer? _recordTimer;
  String? _playingVoiceId;
  int _voiceProgress = 0;
  Timer? _voicePlayTimer;

  // Music player state
  int _currentSongIndex = 0;
  bool _isPlayingMusic = false;
  int _musicPosition = 0;
  Timer? _musicTimer;
  String _selectedPlaylist = 'All';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _recordTimer?.cancel();
    _voicePlayTimer?.cancel();
    _musicTimer?.cancel();
    _tabController.dispose();
    super.dispose();
  }

  // --- Voice Recording ---
  void _toggleRecording() {
    if (_isRecording) {
      _recordTimer?.cancel();
      final duration = _recordSeconds > 0 ? _recordSeconds : 1;
      setState(() => _isRecording = false);
      _showSaveVoiceDialog(duration);
    } else {
      setState(() {
        _isRecording = true;
        _recordSeconds = 0;
      });
      _recordTimer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (mounted) setState(() => _recordSeconds++);
      });
    }
  }

  void _showSaveVoiceDialog(int durationSeconds) {
    final titleCtrl = TextEditingController();
    final catCtrl = TextEditingController(text: 'Story');
    final noteCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Save Voice Note'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Duration: ${formatDuration(durationSeconds)}',
                style: const TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: catCtrl,
              decoration: const InputDecoration(labelText: 'Category'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: noteCtrl,
              maxLines: 2,
              decoration: const InputDecoration(labelText: 'Memory notes / transcript'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Discard')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(minimumSize: const Size(120, 48)),
            onPressed: () {
              widget.appState.addVoiceNote(
                VoiceNote(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  title: titleCtrl.text.trim().isEmpty
                      ? 'Voice Memory ${widget.appState.voiceNotes.length + 1}'
                      : titleCtrl.text.trim(),
                  category: catCtrl.text.trim().isEmpty ? 'Story' : catCtrl.text.trim(),
                  durationSeconds: durationSeconds,
                  transcript: noteCtrl.text.trim(),
                  createdAt: DateTime.now(),
                ),
              );
              Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _toggleVoicePlayback(VoiceNote note) {
    _voicePlayTimer?.cancel();
    if (_playingVoiceId == note.id) {
      setState(() {
        _playingVoiceId = null;
        _voiceProgress = 0;
      });
      return;
    }
    setState(() {
      _playingVoiceId = note.id;
      _voiceProgress = 0;
    });
    _voicePlayTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_voiceProgress >= note.durationSeconds) {
        _voicePlayTimer?.cancel();
        setState(() {
          _playingVoiceId = null;
          _voiceProgress = 0;
        });
      } else {
        setState(() => _voiceProgress++);
      }
    });
  }

  // --- Video Recording ---
  Future<void> _pickVideo(ImageSource source) async {
    String? path;
    try {
      final file = await _picker.pickVideo(source: source);
      path = file?.path;
    } catch (_) {
      path = null;
    }
    if (!mounted) return;
    _showAddVideoDialog(path);
  }

  void _showAddVideoDialog(String? path) {
    final titleCtrl = TextEditingController();
    final yearCtrl = TextEditingController(text: '2026');
    final notesCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Save Video Memory'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(labelText: 'Video Title'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: yearCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Year'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: notesCtrl,
              maxLines: 2,
              decoration: const InputDecoration(labelText: 'Notes'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(minimumSize: const Size(120, 48)),
            onPressed: () {
              final title = titleCtrl.text.trim();
              if (title.isEmpty) return;
              widget.appState.addVideo(
                VideoMemory(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  title: title,
                  year: yearCtrl.text.trim(),
                  notes: notesCtrl.text.trim(),
                  videoPath: path,
                  durationSeconds: 45,
                  createdAt: DateTime.now(),
                ),
              );
              Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  // --- Music Player ---
  void _toggleMusic() {
    if (widget.appState.songs.isEmpty) return;
    if (_isPlayingMusic) {
      _musicTimer?.cancel();
      setState(() => _isPlayingMusic = false);
    } else {
      setState(() => _isPlayingMusic = true);
      _musicTimer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!mounted || widget.appState.songs.isEmpty) return;
        final track = widget.appState.songs[_currentSongIndex % widget.appState.songs.length];
        if (_musicPosition >= track.durationSeconds) {
          setState(() {
            _musicPosition = 0;
            _currentSongIndex = (_currentSongIndex + 1) % widget.appState.songs.length;
          });
        } else {
          setState(() => _musicPosition++);
        }
      });
    }
  }

  void _showAddSongDialog() {
    final titleCtrl = TextEditingController();
    final artistCtrl = TextEditingController();
    final playlistCtrl = TextEditingController(text: 'Favorites');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(widget.appState.s.addSong),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(labelText: 'Song Title'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: artistCtrl,
              decoration: const InputDecoration(labelText: 'Artist / Singer'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: playlistCtrl,
              decoration: const InputDecoration(labelText: 'Playlist Name'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(minimumSize: const Size(120, 48)),
            onPressed: () {
              if (titleCtrl.text.trim().isEmpty) return;
              widget.appState.addSong(
                SongTrack(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  title: titleCtrl.text.trim(),
                  artist: artistCtrl.text.trim().isEmpty
                      ? 'Classic Artist'
                      : artistCtrl.text.trim(),
                  mood: 'Nostalgic',
                  playlist: playlistCtrl.text.trim().isEmpty
                      ? 'Favorites'
                      : playlistCtrl.text.trim(),
                  durationSeconds: 210,
                ),
              );
              Navigator.pop(ctx);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.appState.s;
    final playlists = {'All', ...widget.appState.songs.map((e) => e.playlist)}.toList();
    final filteredSongs = _selectedPlaylist == 'All'
        ? widget.appState.songs
        : widget.appState.songs.where((e) => e.playlist == _selectedPlaylist).toList();
    final activeTrack = widget.appState.songs.isNotEmpty
        ? widget.appState.songs[_currentSongIndex % widget.appState.songs.length]
        : null;

    return Scaffold(
      appBar: AppBar(
        title: Text(s.mediaTitle),
        bottom: TabBar(
          controller: _tabController,
          labelStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          tabs: [
            Tab(icon: const Icon(Icons.mic_rounded), text: s.tabVoice),
            Tab(icon: const Icon(Icons.videocam_rounded), text: s.tabVideo),
            Tab(icon: const Icon(Icons.music_note_rounded), text: s.tabMusic),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Voice Archive Tab
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                color: _isRecording
                    ? AppTheme.accentRose.withAlpha(30)
                    : AppTheme.primaryAmber.withAlpha(25),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Icon(
                        _isRecording ? Icons.graphic_eq_rounded : Icons.mic_rounded,
                        size: 56,
                        color: _isRecording ? AppTheme.accentRose : AppTheme.primaryAmber,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _isRecording
                            ? formatDuration(_recordSeconds)
                            : 'Tap to record a voice memory',
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 14),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              _isRecording ? AppTheme.accentRose : AppTheme.primaryAmber,
                        ),
                        onPressed: _toggleRecording,
                        icon: Icon(_isRecording ? Icons.stop_rounded : Icons.mic_rounded),
                        label: Text(_isRecording ? s.stopRecording : s.startRecording),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ...widget.appState.voiceNotes.map((note) {
                final playing = _playingVoiceId == note.id;
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            IconButton.filled(
                              onPressed: () => _toggleVoicePlayback(note),
                              icon: Icon(
                                  playing ? Icons.pause_rounded : Icons.play_arrow_rounded),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(note.title,
                                      style: const TextStyle(
                                          fontSize: 17, fontWeight: FontWeight.w800)),
                                  Text(
                                    '${note.category} • ${formatDuration(note.durationSeconds)}',
                                    style: const TextStyle(fontSize: 13),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline_rounded),
                              onPressed: () => widget.appState.deleteVoiceNote(note.id),
                            ),
                          ],
                        ),
                        if (playing) ...[
                          const SizedBox(height: 8),
                          LinearProgressIndicator(
                            value: note.durationSeconds > 0
                                ? _voiceProgress / note.durationSeconds
                                : 0,
                          ),
                        ],
                        if (note.transcript.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Text(note.transcript, style: const TextStyle(fontSize: 14)),
                        ],
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),

          // Video Archive Tab
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _pickVideo(ImageSource.camera),
                      icon: const Icon(Icons.videocam_rounded),
                      label: const Text('Record Video'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _pickVideo(ImageSource.gallery),
                      icon: const Icon(Icons.video_library_rounded),
                      label: const Text('Upload Video'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ...widget.appState.videos.map(
                (vid) => Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(14),
                    leading: const CircleAvatar(
                      radius: 26,
                      backgroundColor: AppTheme.secondaryTeal,
                      child: Icon(Icons.play_circle_fill_rounded,
                          color: Colors.white, size: 30),
                    ),
                    title: Text(vid.title,
                        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                    subtitle: Text(
                      '${vid.year} • ${formatDuration(vid.durationSeconds)}\n${vid.notes}',
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.share_rounded),
                          onPressed: () => Share.share(
                              'Video Memory: ${vid.title} (${vid.year})\n${vid.notes}'),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete_outline_rounded),
                          onPressed: () => widget.appState.deleteVideo(vid.id),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Music Player & Playlists Tab
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (activeTrack != null)
                Card(
                  color: const Color(0xFF4338CA).withAlpha(24),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      children: [
                        const CircleAvatar(
                          radius: 34,
                          backgroundColor: Color(0xFF4338CA),
                          child: Icon(Icons.music_note_rounded,
                              color: Colors.white, size: 36),
                        ),
                        const SizedBox(height: 10),
                        Text(activeTrack.title,
                            style: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w800)),
                        Text('${activeTrack.artist} • ${activeTrack.playlist}'),
                        const SizedBox(height: 12),
                        Slider(
                          value: _musicPosition
                              .clamp(0, activeTrack.durationSeconds)
                              .toDouble(),
                          max: activeTrack.durationSeconds.toDouble(),
                          onChanged: (v) => setState(() => _musicPosition = v.round()),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(formatDuration(_musicPosition)),
                            Text(formatDuration(activeTrack.durationSeconds)),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              iconSize: 36,
                              icon: const Icon(Icons.skip_previous_rounded),
                              onPressed: () => setState(() {
                                _musicPosition = 0;
                                _currentSongIndex = (_currentSongIndex - 1 +
                                        widget.appState.songs.length) %
                                    widget.appState.songs.length;
                              }),
                            ),
                            const SizedBox(width: 12),
                            IconButton.filled(
                              iconSize: 40,
                              onPressed: _toggleMusic,
                              icon: Icon(_isPlayingMusic
                                  ? Icons.pause_rounded
                                  : Icons.play_arrow_rounded),
                            ),
                            const SizedBox(width: 12),
                            IconButton(
                              iconSize: 36,
                              icon: const Icon(Icons.skip_next_rounded),
                              onPressed: () => setState(() {
                                _musicPosition = 0;
                                _currentSongIndex = (_currentSongIndex + 1) %
                                    widget.appState.songs.length;
                              }),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: playlists
                            .map((pl) => Padding(
                                  padding: const EdgeInsets.only(right: 8),
                                  child: ChoiceChip(
                                    label: Text(pl),
                                    selected: _selectedPlaylist == pl,
                                    onSelected: (_) =>
                                        setState(() => _selectedPlaylist = pl),
                                  ),
                                ))
                            .toList(),
                      ),
                    ),
                  ),
                  IconButton.filledTonal(
                    tooltip: s.addSong,
                    onPressed: _showAddSongDialog,
                    icon: const Icon(Icons.add_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ...filteredSongs.map((track) {
                final idx = widget.appState.songs.indexOf(track);
                final isCurrent = idx == _currentSongIndex;
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: Icon(
                      isCurrent && _isPlayingMusic
                          ? Icons.equalizer_rounded
                          : Icons.queue_music_rounded,
                      color: const Color(0xFF4338CA),
                      size: 30,
                    ),
                    title: Text(track.title,
                        style: const TextStyle(fontWeight: FontWeight.w700)),
                    subtitle: Text('${track.artist} • ${track.playlist}'),
                    trailing: Text(formatDuration(track.durationSeconds)),
                    onTap: () {
                      setState(() {
                        _currentSongIndex = idx;
                        _musicPosition = 0;
                        _isPlayingMusic = true;
                      });
                    },
                  ),
                );
              }),
            ],
          ),
        ],
      ),
    );
  }
}
