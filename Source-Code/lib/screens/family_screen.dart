import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../models/memory_models.dart';
import '../services/app_state.dart';
import '../theme/app_theme.dart';

class FamilyScreen extends StatefulWidget {
  final AppState appState;
  const FamilyScreen({super.key, required this.appState});

  @override
  State<FamilyScreen> createState() => _FamilyScreenState();
}

class _FamilyScreenState extends State<FamilyScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _showAddMemberDialog() {
    final nameCtrl = TextEditingController();
    final relCtrl = TextEditingController();
    final yearCtrl = TextEditingController();
    final bioCtrl = TextEditingController();
    final favCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(widget.appState.s.addMember),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Name')),
              const SizedBox(height: 8),
              TextField(controller: relCtrl, decoration: const InputDecoration(labelText: 'Relation (e.g. Grandfather)')),
              const SizedBox(height: 8),
              TextField(controller: yearCtrl, decoration: const InputDecoration(labelText: 'Birth Year')),
              const SizedBox(height: 8),
              TextField(controller: phoneCtrl, decoration: const InputDecoration(labelText: 'Phone Number')),
              const SizedBox(height: 8),
              TextField(controller: bioCtrl, maxLines: 2, decoration: const InputDecoration(labelText: 'Short Bio')),
              const SizedBox(height: 8),
              TextField(controller: favCtrl, maxLines: 2, decoration: const InputDecoration(labelText: 'Favorite Memory')),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(minimumSize: const Size(120, 48)),
            onPressed: () {
              if (nameCtrl.text.trim().isEmpty) return;
              widget.appState.addFamilyMember(
                FamilyMember(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  name: nameCtrl.text.trim(),
                  relation: relCtrl.text.trim().isEmpty ? 'Family' : relCtrl.text.trim(),
                  birthYear: yearCtrl.text.trim(),
                  bio: bioCtrl.text.trim(),
                  favoriteMemory: favCtrl.text.trim(),
                  phone: phoneCtrl.text.trim(),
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

  void _showAddReminderDialog() {
    final titleCtrl = TextEditingController();
    final timeCtrl = TextEditingController(text: '07:00 PM');
    final msgCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(widget.appState.s.addReminder),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: 'Reminder Title')),
            const SizedBox(height: 8),
            TextField(controller: timeCtrl, decoration: const InputDecoration(labelText: 'Time (e.g. 09:00 AM)')),
            const SizedBox(height: 8),
            TextField(controller: msgCtrl, maxLines: 2, decoration: const InputDecoration(labelText: 'Message')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(minimumSize: const Size(120, 48)),
            onPressed: () {
              if (titleCtrl.text.trim().isEmpty) return;
              widget.appState.addReminder(
                MemoryReminder(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  title: titleCtrl.text.trim(),
                  timeLabel: timeCtrl.text.trim(),
                  message: msgCtrl.text.trim(),
                  enabled: true,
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

    return Scaffold(
      appBar: AppBar(
        title: Text(s.familyTitle),
        bottom: TabBar(
          controller: _tabController,
          labelStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          tabs: [
            Tab(icon: const Icon(Icons.groups_rounded), text: s.tabProfiles),
            Tab(icon: const Icon(Icons.notifications_active_rounded), text: s.tabReminders),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Family Profiles + Sharing Tab
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ElevatedButton.icon(
                onPressed: () => Share.share(widget.appState.generateFamilyMemorySummary()),
                icon: const Icon(Icons.share_rounded),
                label: Text(s.shareFamilyBook),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: _showAddMemberDialog,
                icon: const Icon(Icons.person_add_alt_1_rounded),
                label: Text(s.addMember),
              ),
              const SizedBox(height: 16),
              ...widget.appState.familyMembers.map(
                (m) => Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 26,
                              backgroundColor: AppTheme.primaryAmber,
                              child: Text(
                                m.name.isNotEmpty ? m.name[0].toUpperCase() : 'F',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(m.name,
                                      style: const TextStyle(
                                          fontSize: 19, fontWeight: FontWeight.w800)),
                                  Text(
                                    '${m.relation}${m.birthYear.isNotEmpty ? " • Born ${m.birthYear}" : ""}',
                                    style: const TextStyle(
                                      color: AppTheme.secondaryTeal,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline_rounded),
                              onPressed: () => widget.appState.deleteFamilyMember(m.id),
                            ),
                          ],
                        ),
                        if (m.bio.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Text(m.bio, style: const TextStyle(fontSize: 15)),
                        ],
                        if (m.favoriteMemory.isNotEmpty) ...[
                          const SizedBox(height: 6),
                          Text('Favorite Memory: ${m.favoriteMemory}',
                              style: const TextStyle(fontStyle: FontStyle.italic)),
                        ],
                        if (m.phone.isNotEmpty) ...[
                          const SizedBox(height: 6),
                          Text('Phone: ${m.phone}',
                              style: const TextStyle(fontWeight: FontWeight.w600)),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Daily Memory Reminders Tab
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ElevatedButton.icon(
                onPressed: _showAddReminderDialog,
                icon: const Icon(Icons.alarm_add_rounded),
                label: Text(s.addReminder),
              ),
              const SizedBox(height: 16),
              ...widget.appState.reminders.map(
                (r) => Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    value: r.enabled,
                    onChanged: (v) => widget.appState.toggleReminder(r.id, v),
                    title: Text('${r.timeLabel} — ${r.title}',
                        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                    subtitle: Text(r.message, style: const TextStyle(fontSize: 14)),
                    secondary: IconButton(
                      icon: const Icon(Icons.delete_outline_rounded),
                      onPressed: () => widget.appState.deleteReminder(r.id),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
