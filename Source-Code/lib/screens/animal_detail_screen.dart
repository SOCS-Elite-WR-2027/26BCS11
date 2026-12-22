import 'package:flutter/material.dart';
import '../models/zootrail_models.dart';
import '../theme/zootrail_theme.dart';
import '../widgets/accessible_card.dart';

class AnimalDetailScreen extends StatelessWidget {
  const AnimalDetailScreen({
    super.key,
    required this.animal,
    this.isOffline = false,
  });

  final AnimalProfile animal;
  final bool isOffline;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(animal.commonName)),
      body: ListView(
        padding: const EdgeInsets.all(ZooTrailTheme.spaceMd),
        children: [
          Semantics(
            label: 'Illustration placeholder for ${animal.commonName}. ${animal.licenseNote}',
            child: Container(
              height: 160,
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(ZooTrailTheme.radiusMd),
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.pets, size: 56, color: scheme.onPrimaryContainer),
                    const SizedBox(height: 8),
                    Text(
                      animal.licenseNote,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: scheme.onPrimaryContainer,
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: ZooTrailTheme.spaceMd),
          Text(
            animal.commonName,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          Text(
            animal.scientificName,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontStyle: FontStyle.italic,
                ),
          ),
          if (isOffline) ...[
            const SizedBox(height: ZooTrailTheme.spaceSm),
            const Chip(
              avatar: Icon(Icons.offline_pin, size: 18),
              label: Text('Available offline'),
            ),
          ],
          const SizedBox(height: ZooTrailTheme.spaceMd),
          AccessibleCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Habitat', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(animal.habitat),
                const SizedBox(height: ZooTrailTheme.spaceMd),
                Text(
                  'Conservation Status',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(animal.conservationStatus),
              ],
            ),
          ),
          AccessibleCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Story', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(animal.story),
                const SizedBox(height: ZooTrailTheme.spaceMd),
                Text('Fun Fact', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(animal.funFact),
              ],
            ),
          ),
          AccessibleCard(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.shield_outlined, color: scheme.error),
                const SizedBox(width: ZooTrailTheme.spaceSm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Visitor Safety Guidance',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(animal.safetyTip),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
