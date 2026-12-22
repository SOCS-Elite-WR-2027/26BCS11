import 'package:flutter/material.dart';
import '../data/zootrail_database.dart';
import '../models/zootrail_models.dart';
import '../theme/zootrail_theme.dart';
import '../widgets/accessible_card.dart';

/// Conservation project cards, optional local pledges (no financial commitment),
/// and visitor-confirmed official external donation links.
class ConservationScreen extends StatefulWidget {
  const ConservationScreen({super.key});

  @override
  State<ConservationScreen> createState() => _ConservationScreenState();
}

class _ConservationScreenState extends State<ConservationScreen> {
  final _db = ZooTrailDatabase.instance;

  Future<void> _makePledge(ConservationProject project) async {
    final controller = TextEditingController();
    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Make a Local Pledge'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Pledges are personal reminders stored only on this device. No money or card details are collected.',
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: 'My conservation action',
                hintText: 'e.g. Bring a reusable bottle on every visit',
              ),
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
            child: const Text('Save Pledge'),
          ),
        ],
      ),
    );

    if (saved == true && controller.text.trim().isNotEmpty) {
      final pledge = VisitorPledge(
        id: 'pledge_${DateTime.now().millisecondsSinceEpoch}',
        projectId: project.id,
        pledgeText: controller.text.trim(),
        createdAt: DateTime.now().toIso8601String().substring(0, 10),
      );
      setState(() => _db.addPledge(pledge));
    }
    controller.dispose();
  }

  Future<void> _confirmDonationLink(ConservationProject project) async {
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Official External Link'),
        content: Text(
          'You are choosing to visit the external organisation page:\n\n${project.officialUrl}\n\nZooTrail never collects card details.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final projects = _db.projects;
    final pledges = _db.pledges;

    return ListView(
      padding: const EdgeInsets.all(ZooTrailTheme.spaceMd),
      children: [
        Text(
          'Conservation Projects',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: ZooTrailTheme.spaceXs),
        Text(
          'Demo partner entries are clearly labelled. Pledges are non-financial local actions.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        ...projects.map(
          (project) => AccessibleCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(project.title, style: Theme.of(context).textTheme.titleMedium),
                Text(
                  '${project.organisation} • ${project.source}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 6),
                Text(project.purpose),
                const SizedBox(height: 4),
                Text(
                  'Updated ${project.lastUpdated}${project.isDemoData ? ' • Demo content' : ''}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    FilledButton.tonalIcon(
                      onPressed: () => _makePledge(project),
                      icon: const Icon(Icons.volunteer_activism_outlined),
                      label: const Text('Make Pledge'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => _confirmDonationLink(project),
                      icon: const Icon(Icons.open_in_new),
                      label: const Text('Official Page'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: ZooTrailTheme.spaceLg),
        Text(
          'My Local Pledges (${pledges.length})',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        if (pledges.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Text('No pledges saved yet.'),
          )
        else
          ...pledges.map(
            (p) => ListTile(
              leading: const Icon(Icons.check_circle_outline),
              title: Text(p.pledgeText),
              subtitle: Text('Saved on ${p.createdAt}'),
            ),
          ),
      ],
    );
  }
}
