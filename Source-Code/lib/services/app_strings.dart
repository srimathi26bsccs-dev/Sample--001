class AppStrings {
  final bool isTamil;
  const AppStrings(this.isTamil);

  String get appName => isTamil ? 'நினைவுப் பாதை' : 'Memory Lane Elders';
  String get greeting =>
      isTamil ? 'வணக்கம், உங்கள் நினைவுகள் பத்திரமாக உள்ளன' : 'Welcome back, your memories are safe';
  String get subtitle => isTamil
      ? 'புகைப்படங்கள், கதைகள், குரல் பதிவுகள் மற்றும் இசை'
      : 'Photos, stories, voice notes & favorite songs';

  // Navigation
  String get navHome => isTamil ? 'முகப்பு' : 'Home';
  String get navPhotos => isTamil ? 'படங்கள்' : 'Photos';
  String get navStories => isTamil ? 'கதைகள்' : 'Stories';
  String get navMedia => isTamil ? 'ஒலி/இசை' : 'Media';
  String get navFamily => isTamil ? 'குடும்பம்' : 'Family';

  // Dashboard
  String get todayPrompt => isTamil ? 'இன்றைய நினைவுக் கேள்வி' : 'Today\'s Memory Prompt';
  String get answerNow => isTamil ? 'இப்போது பதில் எழுதவும்' : 'Answer This Memory';
  String get quickActions => isTamil ? 'விரைவு செயல்கள்' : 'Quick Actions';
  String get addPhoto => isTamil ? 'படம் சேர்' : 'Add Photo';
  String get recordVoice => isTamil ? 'குரல் பதிவு' : 'Voice Note';
  String get addVideo => isTamil ? 'வீடியோ' : 'Video';
  String get playMusic => isTamil ? 'இசை கேள்' : 'Play Music';
  String get memorySummary => isTamil ? 'உங்கள் நினைவுப் பெட்டகம்' : 'Your Memory Vault';
  String get recentMemories => isTamil ? 'சமீபத்திய நினைவுகள்' : 'Recent Memories';
  String get settings => isTamil ? 'அமைப்புகள்' : 'Settings';

  // Photos & Albums
  String get photosTitle => isTamil ? 'குடும்ப புகைப்படங்கள்' : 'Family Photos';
  String get tabGallery => isTamil ? 'தொகுப்பு' : 'Gallery';
  String get tabAlbums => isTamil ? 'ஆல்பங்கள்' : 'Albums';
  String get tabTimeline => isTamil ? 'காலவரிசை' : 'Timeline';
  String get uploadGallery => isTamil ? 'கேலரியில் இருந்து எடு' : 'Pick from Gallery';
  String get takePhoto => isTamil ? 'கேமராவில் எடு' : 'Take Photo';
  String get createAlbum => isTamil ? 'புதிய ஆல்பம்' : 'New Album';
  String get shareMemory => isTamil ? 'பகிர்' : 'Share';

  // Stories
  String get storiesTitle => isTamil ? 'நினைவுக் கதைகள்' : 'Memory Stories';
  String get saveStory => isTamil ? 'கதையைச் சேமி' : 'Save Story';
  String get answered => isTamil ? 'பதில் அளிக்கப்பட்டது' : 'Saved';
  String get writeMemoryHint =>
      isTamil ? 'உங்கள் இனிய நினைவை இங்கே எழுதுங்கள்...' : 'Write your cherished memory here...';

  // Media
  String get mediaTitle => isTamil ? 'குரல், வீடியோ & இசை' : 'Voice, Video & Music';
  String get tabVoice => isTamil ? 'குரல்' : 'Voice';
  String get tabVideo => isTamil ? 'வீடியோ' : 'Video';
  String get tabMusic => isTamil ? 'இசை' : 'Music';
  String get startRecording => isTamil ? 'பதிவு தொடங்கு' : 'Start Recording';
  String get stopRecording => isTamil ? 'பதிவு நிறுத்து' : 'Stop & Save';
  String get addSong => isTamil ? 'பாடல் சேர்' : 'Add Song';

  // Family
  String get familyTitle => isTamil ? 'குடும்பம் & நினைவூட்டல்கள்' : 'Family & Reminders';
  String get tabProfiles => isTamil ? 'உறுப்பினர்கள்' : 'Profiles';
  String get tabReminders => isTamil ? 'நினைவூட்டல்' : 'Reminders';
  String get addMember => isTamil ? 'குடும்ப உறுப்பினர் சேர்' : 'Add Family Member';
  String get addReminder => isTamil ? 'நினைவூட்டல் சேர்' : 'Add Reminder';
  String get shareFamilyBook =>
      isTamil ? 'குடும்ப நினைவுப் புத்தகத்தைப் பகிர்' : 'Share Family Memory Book';

  // Settings
  String get settingsTitle => isTamil ? 'அமைப்புகள் & பாதுகாப்பு' : 'Settings & Privacy';
  String get language => isTamil ? 'மொழி' : 'Language';
  String get textSize => isTamil ? 'எழுத்து அளவு' : 'Text Size';
  String get darkMode => isTamil ? 'இருள் பயன்முறை' : 'Dark Mode';
  String get highContrast => isTamil ? 'அதிக மாறுபாடு' : 'High Contrast';
  String get offlineStorage => isTamil ? 'ஆஃப்லைன் சேமிப்பகம்' : 'Offline Storage';
  String get exportBackup => isTamil ? 'காப்புப் பிரதி எடு' : 'Export Backup (Share JSON)';
  String get privacyLock => isTamil ? 'தனிப்பட்ட நினைவுப் பாதுகாப்பு' : 'Private Vault Lock';
  String get localOnly => isTamil ? 'தரவு உங்கள் போனில் மட்டும்' : 'Local-only Offline Mode';
}
