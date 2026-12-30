import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../models/memory_models.dart';
import '../services/app_state.dart';
import '../theme/app_theme.dart';

class StoriesScreen extends StatelessWidget {
  final AppState appState;
  const StoriesScreen({super.key, required this.appState});

  void _openAnswerDialog(BuildContext context, StoryEntry story) {
    final ctrl = TextEditingController(text: story.answer);
    final isTa = appState.isTamil;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(story.category),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isTa ? story.questionTa : story.questionEn,
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: ctrl,
                maxLines: 5,
                style: const TextStyle(fontSize: 16),
                decoration: InputDecoration(
                  hintText: appState.s.writeMemoryHint,
                ),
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
            style: ElevatedButton.styleFrom(minimumSize: const Size(130, 48)),
            onPressed: () {
              appState.saveStoryAnswer(story.id, ctrl.text.trim());
              Navigator.pop(ctx);
            },
            child: Text(appState.s.saveStory),
          ),
        ],
      ),
    );
  }

  void _addCustomQuestion(BuildContext context) {
    final qCtrl = TextEditingController();
    final catCtrl = TextEditingController(text: 'Family');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Storytelling Question'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: catCtrl,
              decoration: const InputDecoration(labelText: 'Category'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: qCtrl,
              maxLines: 2,
              decoration: const InputDecoration(labelText: 'Question'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(minimumSize: const Size(120, 48)),
            onPressed: () {
              final q = qCtrl.text.trim();
              if (q.isEmpty) return;
              appState.addCustomStory(
                StoryEntry(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  category: catCtrl.text.trim().isEmpty ? 'Memory' : catCtrl.text.trim(),
                  questionEn: q,
                  questionTa: q,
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
    final s = appState.s;

    return Scaffold(
      appBar: AppBar(
        title: Text(s.storiesTitle),
        actions: [
          IconButton(
            tooltip: 'Add Question',
            icon: const Icon(Icons.add_circle_outline_rounded, size: 28),
            onPressed: () => _addCustomQuestion(context),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: appState.stories.length,
        itemBuilder: (ctx, i) {
          final story = appState.stories[i];
          final hasAnswer = story.answer.trim().isNotEmpty;
          return Card(
            margin: const EdgeInsets.only(bottom: 14),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Chip(
                        label: Text(
                          story.category,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        backgroundColor: AppTheme.primaryAmber.withAlpha(35),
                      ),
                      const Spacer(),
                      if (hasAnswer)
                        Chip(
                          avatar: const Icon(Icons.check_circle_rounded,
                              color: AppTheme.secondaryTeal, size: 18),
                          label: Text(s.answered),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    appState.isTamil ? story.questionTa : story.questionEn,
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      height: 1.35,
                    ),
                  ),
                  if (hasAnswer) ...[
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.secondaryTeal.withAlpha(22),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        story.answer,
                        style: const TextStyle(fontSize: 16, height: 1.45),
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _openAnswerDialog(context, story),
                          icon: const Icon(Icons.edit_rounded),
                          label: Text(hasAnswer ? 'Edit Story' : s.answerNow),
                        ),
                      ),
                      if (hasAnswer) ...[
                        const SizedBox(width: 8),
                        IconButton.filledTonal(
                          icon: const Icon(Icons.share_rounded),
                          onPressed: () => Share.share(
                            '${story.questionEn}\n\n${story.answer}\n\n— Memory Lane Elders',
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
