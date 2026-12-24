import 'package:flutter/material.dart';
import '../data/zootrail_database.dart';
import '../models/zootrail_models.dart';
import '../theme/zootrail_theme.dart';
import '../widgets/accessible_card.dart';

/// Audio stories (no autoplay, with transcripts) and personal visit itinerary.
class StoriesScreen extends StatefulWidget {
  const StoriesScreen({super.key});

  @override
  State<StoriesScreen> createState() => _StoriesScreenState();
}

class _StoriesScreenState extends State<StoriesScreen> {
  final _db = ZooTrailDatabase.instance;
  String? _playingStoryId;
  double _position = 0.0;
  double _volume = 0.8;

  bool _hasTimeOverlap(List<FeedingEvent> selected) {
    final times = <String>{};
    for (final e in selected) {
      if (!times.add(e.time)) return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final stories = _db.stories;
    final itineraryIds = _db.itineraryIds;
    final selectedEvents = _db.feedingEvents
        .where((e) => itineraryIds.contains(e.id))
        .toList();
    final overlap = _hasTimeOverlap(selectedEvents);

    return ListView(
      padding: const EdgeInsets.all(ZooTrailTheme.spaceMd),
      children: [
        Text('Audio Stories', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: ZooTrailTheme.spaceXs),
        Text(
          'Autoplay is disabled. Tap play to listen or read the full transcript.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: ZooTrailTheme.spaceSm),
        ...stories.map((story) {
          final isPlaying = _playingStoryId == story.id;
          return AccessibleCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(story.title, style: Theme.of(context).textTheme.titleMedium),
                Text(
                  '${story.durationSeconds}s • ${story.license}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: ZooTrailTheme.spaceSm),
                Row(
                  children: [
                    IconButton.filled(
                      tooltip: isPlaying ? 'Pause story' : 'Play story',
                      onPressed: () {
                        setState(() {
                          _playingStoryId = isPlaying ? null : story.id;
                        });
                      },
                      icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
                    ),
                    Expanded(
                      child: Slider(
                        value: isPlaying ? _position : 0,
                        onChanged: isPlaying
                            ? (v) => setState(() => _position = v)
                            : null,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.volume_up, size: 18),
                    Expanded(
                      child: Slider(
                        value: _volume,
                        onChanged: (v) => setState(() => _volume = v),
                      ),
                    ),
                  ],
                ),
                ExpansionTile(
                  tilePadding: EdgeInsets.zero,
                  title: const Text('Text transcript'),
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(story.transcript),
                    ),
                  ],
                ),
              ],
            ),
          );
        }),
        const SizedBox(height: ZooTrailTheme.spaceLg),
        Text('Visit Itinerary', style: Theme.of(context).textTheme.titleLarge),
        if (overlap)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: ZooTrailTheme.spaceSm),
            child: MaterialBanner(
              content: const Text('Some saved feeding sessions overlap in time.'),
              actions: const [SizedBox.shrink()],
            ),
          ),
        ..._db.feedingEvents.map((event) {
          final saved = itineraryIds.contains(event.id);
          return CheckboxListTile(
            value: saved,
            onChanged: (_) => setState(() => _db.toggleItineraryItem(event.id)),
            title: Text(event.title),
            subtitle: Text('${event.time} • ${event.status.name.toUpperCase()}'),
          );
        }),
      ],
    );
  }
}
