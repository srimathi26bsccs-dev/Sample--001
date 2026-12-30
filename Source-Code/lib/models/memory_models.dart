class PhotoMemory {
  final String id;
  final String title;
  final String description;
  final String year;
  final String albumId;
  final String? imagePath;
  final bool isFavorite;
  final String location;
  final DateTime createdAt;

  PhotoMemory({
    required this.id,
    required this.title,
    required this.description,
    required this.year,
    required this.albumId,
    this.imagePath,
    this.isFavorite = false,
    this.location = '',
    required this.createdAt,
  });

  PhotoMemory copyWith({
    String? title,
    String? description,
    String? year,
    String? albumId,
    String? imagePath,
    bool? isFavorite,
    String? location,
  }) =>
      PhotoMemory(
        id: id,
        title: title ?? this.title,
        description: description ?? this.description,
        year: year ?? this.year,
        albumId: albumId ?? this.albumId,
        imagePath: imagePath ?? this.imagePath,
        isFavorite: isFavorite ?? this.isFavorite,
        location: location ?? this.location,
        createdAt: createdAt,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'year': year,
        'albumId': albumId,
        'imagePath': imagePath,
        'isFavorite': isFavorite,
        'location': location,
        'createdAt': createdAt.toIso8601String(),
      };

  factory PhotoMemory.fromJson(Map<String, dynamic> json) => PhotoMemory(
        id: json['id'] as String,
        title: json['title'] as String,
        description: json['description'] as String? ?? '',
        year: json['year'] as String? ?? '',
        albumId: json['albumId'] as String? ?? 'all',
        imagePath: json['imagePath'] as String?,
        isFavorite: json['isFavorite'] as bool? ?? false,
        location: json['location'] as String? ?? '',
        createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
            DateTime.now(),
      );
}

class PhotoAlbum {
  final String id;
  final String name;
  final String era;
  final String description;

  PhotoAlbum({
    required this.id,
    required this.name,
    required this.era,
    required this.description,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'era': era,
        'description': description,
      };

  factory PhotoAlbum.fromJson(Map<String, dynamic> json) => PhotoAlbum(
        id: json['id'] as String,
        name: json['name'] as String,
        era: json['era'] as String? ?? '',
        description: json['description'] as String? ?? '',
      );
}

class StoryEntry {
  final String id;
  final String category;
  final String questionEn;
  final String questionTa;
  final String answer;
  final DateTime? answeredAt;

  StoryEntry({
    required this.id,
    required this.category,
    required this.questionEn,
    required this.questionTa,
    this.answer = '',
    this.answeredAt,
  });

  StoryEntry copyWith({String? answer, DateTime? answeredAt}) => StoryEntry(
        id: id,
        category: category,
        questionEn: questionEn,
        questionTa: questionTa,
        answer: answer ?? this.answer,
        answeredAt: answeredAt ?? this.answeredAt,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'category': category,
        'questionEn': questionEn,
        'questionTa': questionTa,
        'answer': answer,
        'answeredAt': answeredAt?.toIso8601String(),
      };

  factory StoryEntry.fromJson(Map<String, dynamic> json) => StoryEntry(
        id: json['id'] as String,
        category: json['category'] as String,
        questionEn: json['questionEn'] as String,
        questionTa: json['questionTa'] as String,
        answer: json['answer'] as String? ?? '',
        answeredAt: json['answeredAt'] != null
            ? DateTime.tryParse(json['answeredAt'] as String)
            : null,
      );
}

class VoiceNote {
  final String id;
  final String title;
  final String category;
  final int durationSeconds;
  final String transcript;
  final DateTime createdAt;

  VoiceNote({
    required this.id,
    required this.title,
    required this.category,
    required this.durationSeconds,
    this.transcript = '',
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'category': category,
        'durationSeconds': durationSeconds,
        'transcript': transcript,
        'createdAt': createdAt.toIso8601String(),
      };

  factory VoiceNote.fromJson(Map<String, dynamic> json) => VoiceNote(
        id: json['id'] as String,
        title: json['title'] as String,
        category: json['category'] as String? ?? 'Memory',
        durationSeconds: json['durationSeconds'] as int? ?? 0,
        transcript: json['transcript'] as String? ?? '',
        createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
            DateTime.now(),
      );
}

class VideoMemory {
  final String id;
  final String title;
  final String year;
  final String notes;
  final String? videoPath;
  final int durationSeconds;
  final DateTime createdAt;

  VideoMemory({
    required this.id,
    required this.title,
    required this.year,
    required this.notes,
    this.videoPath,
    this.durationSeconds = 0,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'year': year,
        'notes': notes,
        'videoPath': videoPath,
        'durationSeconds': durationSeconds,
        'createdAt': createdAt.toIso8601String(),
      };

  factory VideoMemory.fromJson(Map<String, dynamic> json) => VideoMemory(
        id: json['id'] as String,
        title: json['title'] as String,
        year: json['year'] as String? ?? '',
        notes: json['notes'] as String? ?? '',
        videoPath: json['videoPath'] as String?,
        durationSeconds: json['durationSeconds'] as int? ?? 0,
        createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
            DateTime.now(),
      );
}

class SongTrack {
  final String id;
  final String title;
  final String artist;
  final String mood;
  final String playlist;
  final int durationSeconds;

  SongTrack({
    required this.id,
    required this.title,
    required this.artist,
    required this.mood,
    required this.playlist,
    required this.durationSeconds,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'artist': artist,
        'mood': mood,
        'playlist': playlist,
        'durationSeconds': durationSeconds,
      };

  factory SongTrack.fromJson(Map<String, dynamic> json) => SongTrack(
        id: json['id'] as String,
        title: json['title'] as String,
        artist: json['artist'] as String,
        mood: json['mood'] as String? ?? 'Nostalgic',
        playlist: json['playlist'] as String? ?? 'Favorites',
        durationSeconds: json['durationSeconds'] as int? ?? 180,
      );
}

class FamilyMember {
  final String id;
  final String name;
  final String relation;
  final String birthYear;
  final String bio;
  final String favoriteMemory;
  final String phone;

  FamilyMember({
    required this.id,
    required this.name,
    required this.relation,
    required this.birthYear,
    required this.bio,
    required this.favoriteMemory,
    this.phone = '',
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'relation': relation,
        'birthYear': birthYear,
        'bio': bio,
        'favoriteMemory': favoriteMemory,
        'phone': phone,
      };

  factory FamilyMember.fromJson(Map<String, dynamic> json) => FamilyMember(
        id: json['id'] as String,
        name: json['name'] as String,
        relation: json['relation'] as String,
        birthYear: json['birthYear'] as String? ?? '',
        bio: json['bio'] as String? ?? '',
        favoriteMemory: json['favoriteMemory'] as String? ?? '',
        phone: json['phone'] as String? ?? '',
      );
}

class MemoryReminder {
  final String id;
  final String title;
  final String timeLabel;
  final String message;
  final bool enabled;

  MemoryReminder({
    required this.id,
    required this.title,
    required this.timeLabel,
    required this.message,
    this.enabled = true,
  });

  MemoryReminder copyWith({bool? enabled, String? timeLabel, String? title}) =>
      MemoryReminder(
        id: id,
        title: title ?? this.title,
        timeLabel: timeLabel ?? this.timeLabel,
        message: message,
        enabled: enabled ?? this.enabled,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'timeLabel': timeLabel,
        'message': message,
        'enabled': enabled,
      };

  factory MemoryReminder.fromJson(Map<String, dynamic> json) => MemoryReminder(
        id: json['id'] as String,
        title: json['title'] as String,
        timeLabel: json['timeLabel'] as String,
        message: json['message'] as String? ?? '',
        enabled: json['enabled'] as bool? ?? true,
      );
}
