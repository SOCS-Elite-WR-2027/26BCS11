import 'package:flutter/material.dart';
import '../data/zootrail_database.dart';
import '../models/zootrail_models.dart';
import '../theme/zootrail_theme.dart';
import '../widgets/accessible_card.dart';

/// Feeding schedules with optional local demo keeper management controls.
class FeedingScreen extends StatefulWidget {
  const FeedingScreen({
    super.key,
    this.reminders = const {},
    this.onToggleReminder,
  });

  final Set<String> reminders;
  final ValueChanged<FeedingEvent>? onToggleReminder;

  @override
  State<FeedingScreen> createState() => _FeedingScreenState();
}

class _FeedingScreenState extends State<FeedingScreen> {
  final _db = ZooTrailDatabase.instance;
  bool _keeperMode = false;

  String _exhibitName(String id) {
    final found = _db.exhibits.where((e) => e.id == id);
    return found.isEmpty ? id : found.first.name;
  }

  void _updateStatus(FeedingEvent event, FeedingStatus status) {
    final updated = event.copyWith(
      status: status,
      source: 'Demo Keeper Role (Local)',
      lastUpdated: DateTime.now().toIso8601String().substring(0, 16),
    );
    setState(() => _db.upsertFeedingEvent(updated));
  }

  Future<void> _showAddDialog() async {
    final titleController = TextEditingController();
    final timeController = TextEditingController(text: '16:00');
    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Feeding Session (Demo Keeper)'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Session title'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: timeController,
              decoration: const InputDecoration(labelText: 'Time (HH:MM)'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (saved == true && titleController.text.trim().isNotEmpty) {
      final event = FeedingEvent(
        id: 'feed_demo_${DateTime.now().millisecondsSinceEpoch}',
        exhibitId: _db.exhibits.first.id,
        animalId: _db.animals.first.id,
        title: titleController.text.trim(),
        time: timeController.text.trim().isEmpty ? '16:00' : timeController.text.trim(),
        status: FeedingStatus.scheduled,
        source: 'Demo Keeper Role (Local)',
        lastUpdated: DateTime.now().toIso8601String().substring(0, 16),
      );
      setState(() => _db.upsertFeedingEvent(event));
    }
    titleController.dispose();
    timeController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final events = _db.feedingEvents;
    return ListView(
      padding: const EdgeInsets.all(ZooTrailTheme.spaceMd),
      children: [
        SwitchListTile(
          value: _keeperMode,
          onChanged: (v) => setState(() => _keeperMode = v),
          title: const Text('Demo Keeper Mode'),
          subtitle: const Text('Local demo role only. Production requires server-side permissions.'),
        ),
        if (_keeperMode)
          Padding(
            padding: const EdgeInsets.only(bottom: ZooTrailTheme.spaceSm),
            child: FilledButton.icon(
              onPressed: _showAddDialog,
              icon: const Icon(Icons.add),
              label: const Text('Add feeding session'),
            ),
          ),
        ...events.map((event) {
          final reminded = widget.reminders.contains(event.id);
          return AccessibleCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        event.title,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    Chip(label: Text(event.status.name.toUpperCase())),
                  ],
                ),
                const SizedBox(height: 4),
                Text('${_exhibitName(event.exhibitId)} • ${event.time}'),
                const SizedBox(height: 4),
                Text(
                  'Source: ${event.source} • Updated ${event.lastUpdated}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    if (widget.onToggleReminder != null &&
                        event.status != FeedingStatus.cancelled)
                      OutlinedButton.icon(
                        onPressed: () => widget.onToggleReminder!(event),
                        icon: Icon(
                          reminded
                              ? Icons.notifications_active
                              : Icons.notifications_none,
                        ),
                        label: Text(reminded ? 'Reminder On' : 'Remind Me'),
                      ),
                    if (_keeperMode) ...[
                      TextButton(
                        onPressed: () =>
                            _updateStatus(event, FeedingStatus.delayed),
                        child: const Text('Delay'),
                      ),
                      TextButton(
                        onPressed: () =>
                            _updateStatus(event, FeedingStatus.cancelled),
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () =>
                            _updateStatus(event, FeedingStatus.scheduled),
                        child: const Text('Restore'),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}
