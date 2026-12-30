import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/memory_models.dart';
import 'app_strings.dart';

class AppState extends ChangeNotifier {
  static const _storageKey = 'memory_lane_elders_v1';

  bool _isTamil = false;
  bool _isDarkMode = false;
  bool _highContrast = false;
  double _fontScale = 1.15; // Elderly-friendly larger default font
  bool _localOnlyMode = true;
  bool _vaultPinEnabled = false;
  bool _loaded = false;

  List<PhotoMemory> photos = [];
  List<PhotoAlbum> albums = [];
  List<StoryEntry> stories = [];
  List<VoiceNote> voiceNotes = [];
  List<VideoMemory> videos = [];
  List<SongTrack> songs = [];
  List<FamilyMember> familyMembers = [];
  List<MemoryReminder> reminders = [];

  bool get isTamil => _isTamil;
  bool get isDarkMode => _isDarkMode;
  bool get highContrast => _highContrast;
  double get fontScale => _fontScale;
  bool get localOnlyMode => _localOnlyMode;
  bool get vaultPinEnabled => _vaultPinEnabled;
  bool get isLoaded => _loaded;
  AppStrings get s => AppStrings(_isTamil);

  AppState() {
    _seedDefaults();
    loadFromStorage();
  }

  void _seedDefaults() {
    albums = [
      PhotoAlbum(
        id: 'childhood',
        name: 'Childhood & School',
        era: '1950s – 1960s',
        description: 'Early village memories, school days and lifelong friends.',
      ),
      PhotoAlbum(
        id: 'wedding',
        name: 'Wedding & Family',
        era: '1970s – 1980s',
        description: 'Joyful marriage celebrations and growing family.',
      ),
      PhotoAlbum(
        id: 'festivals',
        name: 'Festivals & Travel',
        era: '1990s – Present',
        description: 'Pongal, Diwali, temple trips and grandchildren visits.',
      ),
    ];

    photos = [
      PhotoMemory(
        id: 'p1',
        title: 'Ancestral Home Courtyard',
        description: 'Morning coffee on the veranda with the whole family listening to radio songs.',
        year: '1968',
        albumId: 'childhood',
        location: 'Madurai',
        isFavorite: true,
        createdAt: DateTime(2026, 12, 20),
      ),
      PhotoMemory(
        id: 'p2',
        title: 'Wedding Day Blessing',
        description: 'Surrounded by parents, cousins and elders smiling warmly.',
        year: '1976',
        albumId: 'wedding',
        location: 'Coimbatore',
        isFavorite: true,
        createdAt: DateTime(2026, 12, 21),
      ),
      PhotoMemory(
        id: 'p3',
        title: 'Pongal Celebration Together',
        description: 'Cooking sweet pongal outdoors with the grandchildren laughing.',
        year: '2024',
        albumId: 'festivals',
        location: 'Chennai',
        isFavorite: false,
        createdAt: DateTime(2026, 12, 24),
      ),
    ];

    stories = [
      StoryEntry(
        id: 'st1',
        category: 'Childhood',
        questionEn: 'What was your favorite game to play after school?',
        questionTa: 'பள்ளி முடிந்ததும் நீங்கள் விரும்பி விளையாடிய விளையாட்டு எது?',
        answer: 'We played kabaddi and marbles under the big banyan tree until sunset.',
        answeredAt: DateTime(2026, 12, 22),
      ),
      StoryEntry(
        id: 'st2',
        category: 'Family',
        questionEn: 'Which family festival memory makes you smile the most?',
        questionTa: 'எந்தக் குடும்பப் பண்டிகை நினைவு உங்களை அதிகம் சிரிக்க வைக்கிறது?',
      ),
      StoryEntry(
        id: 'st3',
        category: 'Music',
        questionEn: 'What song brings back memories of your youth?',
        questionTa: 'உங்கள் இளமைக் காலத்தை நினைவூட்டும் பாடல் எது?',
      ),
      StoryEntry(
        id: 'st4',
        category: 'Wisdom',
        questionEn: 'What life advice would you love to share with your grandchildren?',
        questionTa: 'உங்கள் பேரப்பிள்ளைகளுக்கு நீங்கள் சொல்ல விரும்பும் அறிவுரை என்ன?',
      ),
    ];

    voiceNotes = [
      VoiceNote(
        id: 'v1',
        title: 'Grandmother\'s Lullaby',
        category: 'Songs',
        durationSeconds: 95,
        transcript: 'A gentle evening song sung on the porch when it rained.',
        createdAt: DateTime(2026, 12, 23),
      ),
      VoiceNote(
        id: 'v2',
        title: 'First Train Journey Story',
        category: 'Travel',
        durationSeconds: 142,
        transcript: 'Riding to Chennai for the first time with my uncle and a tiffin box.',
        createdAt: DateTime(2026, 12, 25),
      ),
    ];

    videos = [
      VideoMemory(
        id: 'vid1',
        title: 'Grandchildren Birthday Song',
        year: '2025',
        notes: 'Everyone clapping and cutting the cake together in the living room.',
        durationSeconds: 64,
        createdAt: DateTime(2026, 12, 20),
      ),
    ];

    songs = [
      SongTrack(
        id: 's1',
        title: 'Morning Temple Flute',
        artist: 'Traditional Classical',
        mood: 'Peaceful',
        playlist: 'Morning Calm',
        durationSeconds: 215,
      ),
      SongTrack(
        id: 's2',
        title: 'Old Radio Melody',
        artist: 'Golden Era Classics',
        mood: 'Nostalgic',
        playlist: 'Golden Hits',
        durationSeconds: 248,
      ),
      SongTrack(
        id: 's3',
        title: 'Evening Carnatic Veena',
        artist: 'Instrumental Archive',
        mood: 'Relaxing',
        playlist: 'Evening Rest',
        durationSeconds: 196,
      ),
    ];

    familyMembers = [
      FamilyMember(
        id: 'f1',
        name: 'Meenakshi Ammal',
        relation: 'Grandmother',
        birthYear: '1948',
        bio: 'Loves gardening, filter coffee, and telling bedtime stories.',
        favoriteMemory: 'Family temple trips every summer.',
        phone: '+91 98400 11111',
      ),
      FamilyMember(
        id: 'f2',
        name: 'Subramanian',
        relation: 'Grandfather',
        birthYear: '1944',
        bio: 'Retired school teacher who enjoys classical music and chess.',
        favoriteMemory: 'Teaching grandchildren how to read Tamil poems.',
        phone: '+91 98400 22222',
      ),
      FamilyMember(
        id: 'f3',
        name: 'Ananya',
        relation: 'Granddaughter',
        birthYear: '2014',
        bio: 'Helps record voice stories and upload old photo albums.',
        favoriteMemory: 'Baking together during Pongal holidays.',
        phone: '+91 98400 33333',
      ),
    ];

    reminders = [
      MemoryReminder(
        id: 'r1',
        title: 'Morning Photo Walk',
        timeLabel: '09:00 AM',
        message: 'Look through one favorite family photo album today.',
        enabled: true,
      ),
      MemoryReminder(
        id: 'r2',
        title: 'Evening Story Time',
        timeLabel: '06:30 PM',
        message: 'Answer one storytelling question or record a short voice note.',
        enabled: true,
      ),
      MemoryReminder(
        id: 'r3',
        title: 'Relaxing Music Hour',
        timeLabel: '08:00 PM',
        message: 'Enjoy your favorite nostalgic songs before resting.',
        enabled: false,
      ),
    ];
  }

  Future<void> loadFromStorage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_storageKey);
      if (raw != null && raw.isNotEmpty) {
        final data = jsonDecode(raw) as Map<String, dynamic>;
        importBackupMap(data, persist: false);
      }
    } catch (_) {
      // Fall back to seeded defaults if storage is empty or corrupted
    }
    _loaded = true;
    notifyListeners();
  }

  Future<void> _save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_storageKey, jsonEncode(toBackupMap()));
    } catch (_) {
      // Ignore storage errors gracefully
    }
  }

  Map<String, dynamic> toBackupMap() => {
        'app': 'Memory Lane Elders',
        'version': 1,
        'exportedAt': DateTime.now().toIso8601String(),
        'settings': {
          'isTamil': _isTamil,
          'isDarkMode': _isDarkMode,
          'highContrast': _highContrast,
          'fontScale': _fontScale,
          'localOnlyMode': _localOnlyMode,
          'vaultPinEnabled': _vaultPinEnabled,
        },
        'photos': photos.map((e) => e.toJson()).toList(),
        'albums': albums.map((e) => e.toJson()).toList(),
        'stories': stories.map((e) => e.toJson()).toList(),
        'voiceNotes': voiceNotes.map((e) => e.toJson()).toList(),
        'videos': videos.map((e) => e.toJson()).toList(),
        'songs': songs.map((e) => e.toJson()).toList(),
        'familyMembers': familyMembers.map((e) => e.toJson()).toList(),
        'reminders': reminders.map((e) => e.toJson()).toList(),
      };

  void importBackupMap(Map<String, dynamic> data, {bool persist = true}) {
    final settings = data['settings'] as Map<String, dynamic>?;
    if (settings != null) {
      _isTamil = settings['isTamil'] as bool? ?? _isTamil;
      _isDarkMode = settings['isDarkMode'] as bool? ?? _isDarkMode;
      _highContrast = settings['highContrast'] as bool? ?? _highContrast;
      _fontScale = (settings['fontScale'] as num?)?.toDouble() ?? _fontScale;
      _localOnlyMode = settings['localOnlyMode'] as bool? ?? _localOnlyMode;
      _vaultPinEnabled = settings['vaultPinEnabled'] as bool? ?? _vaultPinEnabled;
    }

    if (data['photos'] is List) {
      photos = (data['photos'] as List)
          .map((e) => PhotoMemory.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    }
    if (data['albums'] is List) {
      albums = (data['albums'] as List)
          .map((e) => PhotoAlbum.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    }
    if (data['stories'] is List) {
      stories = (data['stories'] as List)
          .map((e) => StoryEntry.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    }
    if (data['voiceNotes'] is List) {
      voiceNotes = (data['voiceNotes'] as List)
          .map((e) => VoiceNote.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    }
    if (data['videos'] is List) {
      videos = (data['videos'] as List)
          .map((e) => VideoMemory.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    }
    if (data['songs'] is List) {
      songs = (data['songs'] as List)
          .map((e) => SongTrack.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    }
    if (data['familyMembers'] is List) {
      familyMembers = (data['familyMembers'] as List)
          .map((e) => FamilyMember.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    }
    if (data['reminders'] is List) {
      reminders = (data['reminders'] as List)
          .map((e) => MemoryReminder.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    }

    if (persist) {
      _save();
    }
    notifyListeners();
  }

  // Settings mutations
  void setLanguage(bool tamil) {
    _isTamil = tamil;
    _save();
    notifyListeners();
  }

  void toggleDarkMode(bool value) {
    _isDarkMode = value;
    _save();
    notifyListeners();
  }

  void toggleHighContrast(bool value) {
    _highContrast = value;
    _save();
    notifyListeners();
  }

  void setFontScale(double value) {
    _fontScale = value.clamp(0.95, 1.45);
    _save();
    notifyListeners();
  }

  void toggleLocalOnly(bool value) {
    _localOnlyMode = value;
    _save();
    notifyListeners();
  }

  void toggleVaultPin(bool value) {
    _vaultPinEnabled = value;
    _save();
    notifyListeners();
  }

  // Photos & Albums
  void addPhoto(PhotoMemory photo) {
    photos.insert(0, photo);
    _save();
    notifyListeners();
  }

  void togglePhotoFavorite(String id) {
    final idx = photos.indexWhere((p) => p.id == id);
    if (idx != -1) {
      photos[idx] = photos[idx].copyWith(isFavorite: !photos[idx].isFavorite);
      _save();
      notifyListeners();
    }
  }

  void deletePhoto(String id) {
    photos.removeWhere((p) => p.id == id);
    _save();
    notifyListeners();
  }

  void addAlbum(PhotoAlbum album) {
    albums.add(album);
    _save();
    notifyListeners();
  }

  // Stories
  void saveStoryAnswer(String id, String answer) {
    final idx = stories.indexWhere((s) => s.id == id);
    if (idx != -1) {
      stories[idx] = stories[idx].copyWith(
        answer: answer,
        answeredAt: DateTime.now(),
      );
      _save();
      notifyListeners();
    }
  }

  void addCustomStory(StoryEntry entry) {
    stories.insert(0, entry);
    _save();
    notifyListeners();
  }

  // Voice notes
  void addVoiceNote(VoiceNote note) {
    voiceNotes.insert(0, note);
    _save();
    notifyListeners();
  }

  void deleteVoiceNote(String id) {
    voiceNotes.removeWhere((v) => v.id == id);
    _save();
    notifyListeners();
  }

  // Videos
  void addVideo(VideoMemory video) {
    videos.insert(0, video);
    _save();
    notifyListeners();
  }

  void deleteVideo(String id) {
    videos.removeWhere((v) => v.id == id);
    _save();
    notifyListeners();
  }

  // Music
  void addSong(SongTrack track) {
    songs.add(track);
    _save();
    notifyListeners();
  }

  // Family & Reminders
  void addFamilyMember(FamilyMember member) {
    familyMembers.add(member);
    _save();
    notifyListeners();
  }

  void deleteFamilyMember(String id) {
    familyMembers.removeWhere((m) => m.id == id);
    _save();
    notifyListeners();
  }

  void addReminder(MemoryReminder reminder) {
    reminders.add(reminder);
    _save();
    notifyListeners();
  }

  void toggleReminder(String id, bool enabled) {
    final idx = reminders.indexWhere((r) => r.id == id);
    if (idx != -1) {
      reminders[idx] = reminders[idx].copyWith(enabled: enabled);
      _save();
      notifyListeners();
    }
  }

  void deleteReminder(String id) {
    reminders.removeWhere((r) => r.id == id);
    _save();
    notifyListeners();
  }

  String generateFamilyMemorySummary() {
    final buf = StringBuffer()
      ..writeln('Memory Lane Elders — Family Memory Book')
      ..writeln('Photos: ${photos.length} | Albums: ${albums.length}')
      ..writeln('Stories Saved: ${stories.where((e) => e.answer.trim().isNotEmpty).length}')
      ..writeln('Voice Notes: ${voiceNotes.length} | Videos: ${videos.length}')
      ..writeln('Family Members: ${familyMembers.map((f) => "${f.name} (${f.relation})").join(", ")}')
      ..writeln('\nRecent Highlights:');
    for (final p in photos.take(5)) {
      buf.writeln('• ${p.year.isNotEmpty ? "[${p.year}] " : ""}${p.title}: ${p.description}');
    }
    return buf.toString();
  }
}
