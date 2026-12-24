import 'package:flutter/material.dart';
import 'data/zootrail_database.dart';
import 'models/zootrail_models.dart';
import 'screens/animal_detail_screen.dart';
import 'screens/conservation_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/feeding_screen.dart';
import 'screens/map_screen.dart';
import 'screens/privacy_settings_screen.dart';
import 'screens/stories_screen.dart';
import 'services/notification_service.dart';

class ZooTrailShell extends StatefulWidget {
  const ZooTrailShell({super.key});

  @override
  State<ZooTrailShell> createState() => _ZooTrailShellState();
}

class _ZooTrailShellState extends State<ZooTrailShell> {
  final _db = ZooTrailDatabase.instance;
  final _notifications = NotificationService();
  int _selectedIndex = 0;

  void _openAnimal(AnimalProfile animal) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AnimalDetailScreen(animal: animal),
      ),
    );
  }

  void _onSelectExhibit(Exhibit exhibit) {
    final matching = _db.animals.where((a) => a.exhibitId == exhibit.id);
    if (matching.isNotEmpty) {
      _openAnimal(matching.first);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${exhibit.name}: ${exhibit.description}')),
      );
    }
  }

  void _toggleReminder(FeedingEvent event) {
    final on = _notifications.toggleReminder(event);
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          on
              ? 'Reminder set for ${event.title} (${event.time})'
              : 'Reminder removed for ${event.title}',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      DashboardScreen(
        onOpenMap: () => setState(() => _selectedIndex = 1),
        onOpenFeeding: () => setState(() => _selectedIndex = 2),
        onOpenConservation: () => setState(() => _selectedIndex = 4),
        onOpenAnimal: _openAnimal,
      ),
      MapScreen(
        exhibits: _db.exhibits,
        paths: _db.paths,
        onSelectExhibit: _onSelectExhibit,
      ),
      FeedingScreen(
        reminders: _notifications.activeReminderIds,
        onToggleReminder: _toggleReminder,
      ),
      const StoriesScreen(),
      const ConservationScreen(),
    ];

    const titles = [
      'ZooTrail',
      'Park Map',
      'Feeding Times',
      'Audio Stories',
      'Conservation',
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(titles[_selectedIndex]),
        actions: [
          IconButton(
            tooltip: 'Privacy & Safety',
            icon: const Icon(Icons.shield_outlined),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const PrivacySettingsScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (i) => setState(() => _selectedIndex = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map),
            label: 'Map',
          ),
          NavigationDestination(
            icon: Icon(Icons.schedule_outlined),
            selectedIcon: Icon(Icons.schedule),
            label: 'Feeding',
          ),
          NavigationDestination(
            icon: Icon(Icons.headphones_outlined),
            selectedIcon: Icon(Icons.headphones),
            label: 'Stories',
          ),
          NavigationDestination(
            icon: Icon(Icons.eco_outlined),
            selectedIcon: Icon(Icons.eco),
            label: 'Conserve',
          ),
        ],
      ),
    );
  }
}
