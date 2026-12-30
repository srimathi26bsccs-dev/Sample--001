import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';
import '../models/memory_models.dart';
import '../services/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class PhotosScreen extends StatefulWidget {
  final AppState appState;
  const PhotosScreen({super.key, required this.appState});

  @override
  State<PhotosScreen> createState() => _PhotosScreenState();
}

class _PhotosScreenState extends State<PhotosScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final ImagePicker _picker = ImagePicker();
  String _selectedAlbumId = 'all';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _pickAndAddPhoto(ImageSource source) async {
    String? pickedPath;
    try {
      final file = await _picker.pickImage(source: source, imageQuality: 85);
      pickedPath = file?.path;
    } catch (_) {
      pickedPath = null;
    }
    if (!mounted) return;
    _showAddPhotoDialog(pickedPath);
  }

  void _showAddPhotoDialog(String? imagePath) {
    final titleCtrl = TextEditingController();
    final yearCtrl = TextEditingController(text: '1980');
    final locCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    String albumId = widget.appState.albums.isNotEmpty
        ? widget.appState.albums.first.id
        : 'childhood';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(widget.appState.s.addPhoto),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(labelText: 'Memory Title'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: yearCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Year (e.g. 1976)'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: locCtrl,
                  decoration: const InputDecoration(labelText: 'Place / Location'),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: albumId,
                  decoration: const InputDecoration(labelText: 'Album'),
                  items: widget.appState.albums
                      .map((a) => DropdownMenuItem(
                            value: a.id,
                            child: Text(a.name),
                          ))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setDialogState(() => albumId = v);
                  },
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: descCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(labelText: 'Story behind this photo'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(minimumSize: const Size(120, 48)),
              onPressed: () {
                final title = titleCtrl.text.trim();
                if (title.isEmpty) return;
                widget.appState.addPhoto(
                  PhotoMemory(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    title: title,
                    description: descCtrl.text.trim(),
                    year: yearCtrl.text.trim(),
                    albumId: albumId,
                    location: locCtrl.text.trim(),
                    imagePath: imagePath,
                    createdAt: DateTime.now(),
                  ),
                );
                Navigator.pop(ctx);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddAlbumDialog() {
    final nameCtrl = TextEditingController();
    final eraCtrl = TextEditingController();
    final descCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(widget.appState.s.createAlbum),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Album Name'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: eraCtrl,
                decoration: const InputDecoration(labelText: 'Years / Era (e.g. 1960s)'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: descCtrl,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Description'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(minimumSize: const Size(120, 48)),
            onPressed: () {
              final name = nameCtrl.text.trim();
              if (name.isEmpty) return;
              widget.appState.addAlbum(
                PhotoAlbum(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  name: name,
                  era: eraCtrl.text.trim(),
                  description: descCtrl.text.trim(),
                ),
              );
              Navigator.pop(ctx);
            },
            child: const Text('Create'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.appState.s;
    final filteredPhotos = _selectedAlbumId == 'all'
        ? widget.appState.photos
        : widget.appState.photos.where((p) => p.albumId == _selectedAlbumId).toList();

    final timelinePhotos = [...widget.appState.photos]
      ..sort((a, b) => a.year.compareTo(b.year));

    return Scaffold(
      appBar: AppBar(
        title: Text(s.photosTitle),
        bottom: TabBar(
          controller: _tabController,
          labelStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          tabs: [
            Tab(text: s.tabGallery),
            Tab(text: s.tabAlbums),
            Tab(text: s.tabTimeline),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Gallery tab
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _pickAndAddPhoto(ImageSource.gallery),
                      icon: const Icon(Icons.photo_library_rounded),
                      label: Text(s.uploadGallery, overflow: TextOverflow.ellipsis),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _pickAndAddPhoto(ImageSource.camera),
                      icon: const Icon(Icons.camera_alt_rounded),
                      label: Text(s.takePhoto, overflow: TextOverflow.ellipsis),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              // Album filter chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ChoiceChip(
                      label: const Text('All'),
                      selected: _selectedAlbumId == 'all',
                      onSelected: (_) => setState(() => _selectedAlbumId = 'all'),
                    ),
                    const SizedBox(width: 8),
                    ...widget.appState.albums.map(
                      (a) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(a.name),
                          selected: _selectedAlbumId == a.id,
                          onSelected: (_) => setState(() => _selectedAlbumId = a.id),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              ...filteredPhotos.map(
                (photo) => Card(
                  margin: const EdgeInsets.only(bottom: 14),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MemoryPhotoPreview(
                          imagePath: photo.imagePath,
                          title: photo.title,
                          height: 170,
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                photo.title,
                                style: const TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            IconButton(
                              icon: Icon(
                                photo.isFavorite
                                    ? Icons.favorite_rounded
                                    : Icons.favorite_border_rounded,
                                color: AppTheme.accentRose,
                                size: 28,
                              ),
                              onPressed: () =>
                                  widget.appState.togglePhotoFavorite(photo.id),
                            ),
                            IconButton(
                              icon: const Icon(Icons.share_rounded, size: 26),
                              onPressed: () => Share.share(
                                '${photo.title} (${photo.year})\n${photo.location}\n\n${photo.description}\n\n— Shared from Memory Lane Elders',
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline_rounded, size: 26),
                              onPressed: () => widget.appState.deletePhoto(photo.id),
                            ),
                          ],
                        ),
                        Text(
                          '${photo.year} • ${photo.location}',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.primaryAmber,
                          ),
                        ),
                        if (photo.description.isNotEmpty) ...[
                          const SizedBox(height: 6),
                          Text(
                            photo.description,
                            style: const TextStyle(fontSize: 15, height: 1.4),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Albums tab
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ElevatedButton.icon(
                onPressed: _showAddAlbumDialog,
                icon: const Icon(Icons.create_new_folder_rounded),
                label: Text(s.createAlbum),
              ),
              const SizedBox(height: 16),
              ...widget.appState.albums.map((album) {
                final count = widget.appState.photos
                    .where((p) => p.albumId == album.id)
                    .length;
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: const CircleAvatar(
                      radius: 28,
                      backgroundColor: AppTheme.primaryAmber,
                      child: Icon(Icons.photo_album_rounded, color: Colors.white, size: 28),
                    ),
                    title: Text(
                      album.name,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                    ),
                    subtitle: Text(
                      '${album.era} • $count photos\n${album.description}',
                      style: const TextStyle(fontSize: 14),
                    ),
                    onTap: () {
                      setState(() => _selectedAlbumId = album.id);
                      _tabController.animateTo(0);
                    },
                  ),
                );
              }),
            ],
          ),

          // Timeline tab
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: timelinePhotos.length,
            itemBuilder: (ctx, i) {
              final p = timelinePhotos[i];
              return IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      width: 68,
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppTheme.primaryAmber,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              p.year.isEmpty ? '—' : p.year,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          if (i != timelinePhotos.length - 1)
                            Expanded(
                              child: Container(
                                width: 3,
                                color: AppTheme.primaryAmber.withAlpha(90),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Card(
                        margin: const EdgeInsets.only(bottom: 16),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                p.title,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              if (p.location.isNotEmpty)
                                Text(
                                  p.location,
                                  style: const TextStyle(
                                    color: AppTheme.secondaryTeal,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              const SizedBox(height: 6),
                              Text(
                                p.description,
                                style: const TextStyle(fontSize: 15, height: 1.4),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
