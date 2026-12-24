import 'package:flutter/material.dart';
import '../data/zootrail_database.dart';
import '../services/live_sync_service.dart';
import '../theme/zootrail_theme.dart';
import '../widgets/accessible_card.dart';

class PrivacySettingsScreen extends StatefulWidget {
  const PrivacySettingsScreen({super.key});

  @override
  State<PrivacySettingsScreen> createState() => _PrivacySettingsScreenState();
}

class _PrivacySettingsScreenState extends State<PrivacySettingsScreen> {
  final _sync = LiveSyncService();
  bool _locationEnabled = false;
  bool _notificationsEnabled = true;
  bool _childSafeDefaults = true;

  Future<void> _deleteLocalData() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Local Data?'),
        content: const Text(
          'This removes your saved itinerary and local conservation pledges from this device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      ZooTrailDatabase.instance.clearLocalUserData();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Local visitor data deleted.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Privacy & Safety')),
      body: ListView(
        padding: const EdgeInsets.all(ZooTrailTheme.spaceMd),
        children: [
          AccessibleCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Live Updates', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(
                  _sync.isSimulated
                      ? 'No backend configured. Updates are simulated locally.'
                      : 'Connected to approved park backend.',
                ),
                Text('Last sync: ${_sync.lastSyncLabel}'),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: () async {
                    await _sync.refreshParkUpdates();
                    if (mounted) setState(() {});
                  },
                  icon: const Icon(Icons.sync),
                  label: const Text('Refresh Status'),
                ),
              ],
            ),
          ),
          SwitchListTile(
            value: _locationEnabled,
            onChanged: (v) => setState(() => _locationEnabled = v),
            title: const Text('Foreground location'),
            subtitle: const Text('Requested only when you ask for map directions.'),
          ),
          SwitchListTile(
            value: _notificationsEnabled,
            onChanged: (v) => setState(() => _notificationsEnabled = v),
            title: const Text('Feeding reminders'),
            subtitle: const Text('Optional local alerts for selected feeding sessions.'),
          ),
          SwitchListTile(
            value: _childSafeDefaults,
            onChanged: (v) => setState(() => _childSafeDefaults = v),
            title: const Text('Child-friendly privacy defaults'),
            subtitle: const Text('No ad tracking, no background location, no accounts required.'),
          ),
          const SizedBox(height: ZooTrailTheme.spaceMd),
          AccessibleCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Wildlife Safety Reminder',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                const Text(
                  'Never feed, touch, or approach wildlife. Sensitive animal locations are never exposed in ZooTrail.',
                ),
              ],
            ),
          ),
          const SizedBox(height: ZooTrailTheme.spaceMd),
          OutlinedButton.icon(
            onPressed: _deleteLocalData,
            icon: const Icon(Icons.delete_outline),
            label: const Text('Delete Local Visitor Data'),
          ),
        ],
      ),
    );
  }
}
