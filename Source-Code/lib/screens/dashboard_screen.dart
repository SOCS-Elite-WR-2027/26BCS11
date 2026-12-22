import 'package:flutter/material.dart';
import '../data/demo_park_data.dart';
import '../models/zootrail_models.dart';
import '../theme/zootrail_theme.dart';
import '../widgets/accessible_card.dart';
import '../widgets/data_status_banner.dart';
import '../widgets/state_views.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.onOpenMap,
    required this.onOpenFeeding,
    required this.onOpenConservation,
    required this.onOpenAnimal,
    this.isOffline = false,
    this.isLoading = false,
    this.errorMessage,
    this.onRetry,
  });

  final VoidCallback onOpenMap;
  final VoidCallback onOpenFeeding;
  final VoidCallback onOpenConservation;
  final ValueChanged<AnimalProfile> onOpenAnimal;
  final bool isOffline;
  final bool isLoading;
  final String? errorMessage;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    if (isLoading) return const ZooLoadingView();
    if (errorMessage != null) {
      return ZooErrorView(message: errorMessage!, onRetry: onRetry);
    }

    final park = DemoParkData.park;
    final animal = DemoParkData.animalOfTheDay(DateTime.now());
    final upcoming = DemoParkData.feedingEvents;
    final highlight = DemoParkData.conservationProjects.first;

    return ListView(
      padding: const EdgeInsets.all(ZooTrailTheme.spaceMd),
      children: [
        DataStatusBanner(
          isDemoData: park.isDemoData,
          isOffline: isOffline,
          lastUpdatedLabel: park.lastUpdated,
        ),
        const SizedBox(height: ZooTrailTheme.spaceMd),
        Text(park.name, style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: ZooTrailTheme.spaceXs),
        Text(park.location, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: ZooTrailTheme.spaceLg),
        Text(
          'Animal of the Day',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        AccessibleCard(
          semanticLabel: 'Animal of the day: ${animal.commonName}. Tap for profile.',
          onTap: () => onOpenAnimal(animal),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                child: Icon(
                  Icons.pets,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(width: ZooTrailTheme.spaceMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      animal.commonName,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(animal.scientificName),
                    const SizedBox(height: ZooTrailTheme.spaceXs),
                    Text(animal.funFact, maxLines: 2, overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
        const SizedBox(height: ZooTrailTheme.spaceMd),
        FilledButton.icon(
          onPressed: onOpenMap,
          icon: const Icon(Icons.map_outlined),
          label: const Text('Open Interactive Park Map'),
        ),
        const SizedBox(height: ZooTrailTheme.spaceLg),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Upcoming Feedings',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            TextButton(onPressed: onOpenFeeding, child: const Text('See all')),
          ],
        ),
        if (upcoming.isEmpty)
          const ZooEmptyView(
            title: 'No feeding sessions',
            message: 'Check back later for today\'s schedule.',
          )
        else
          ...upcoming.take(2).map(
                (event) => AccessibleCard(
                  onTap: onOpenFeeding,
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.schedule),
                    title: Text(event.title),
                    subtitle: Text('${event.time} • ${event.status.name.toUpperCase()}'),
                    trailing: const Icon(Icons.chevron_right),
                  ),
                ),
              ),
        const SizedBox(height: ZooTrailTheme.spaceLg),
        Text(
          'Conservation Highlight',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        AccessibleCard(
          onTap: onOpenConservation,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(highlight.title, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: ZooTrailTheme.spaceXs),
              Text(highlight.purpose),
              const SizedBox(height: ZooTrailTheme.spaceSm),
              Text(
                '${highlight.organisation} • Updated ${highlight.lastUpdated}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
