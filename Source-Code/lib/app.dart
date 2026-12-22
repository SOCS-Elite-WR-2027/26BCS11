import 'package:flutter/material.dart';
import 'data/demo_park_data.dart';
import 'models/zootrail_models.dart';
import 'screens/animal_detail_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/map_screen.dart';
import 'widgets/state_views.dart';

class ZooTrailShell extends StatefulWidget {
  const ZooTrailShell({super.key});

  @override
  State<ZooTrailShell> createState() => _ZooTrailShellState();
}

class _ZooTrailShellState extends State<ZooTrailShell> {
  int _selectedIndex = 0;

  void _openAnimal(AnimalProfile animal) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AnimalDetailScreen(animal: animal),
      ),
    );
  }

  void _onSelectExhibit(Exhibit exhibit) {
    final matching = DemoParkData.animals.where((a) => a.exhibitId == exhibit.id);
    if (matching.isNotEmpty) {
      _openAnimal(matching.first);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${exhibit.name}: ${exhibit.description}')),
      );
    }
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
        exhibits: DemoParkData.exhibits,
        paths: DemoParkData.paths,
        onSelectExhibit: _onSelectExhibit,
      ),
      const ZooEmptyView(
        title: 'Feeding Times',
        message: 'Schedule & keeper controls coming in the next milestone.',
        icon: Icons.schedule,
      ),
      const ZooEmptyView(
        title: 'Audio Stories',
        message: 'Audio stories & transcripts coming in the next milestone.',
        icon: Icons.headphones,
      ),
      const ZooEmptyView(
        title: 'Conservation',
        message: 'Conservation projects & pledges coming in the next milestone.',
        icon: Icons.eco_outlined,
      ),
    ];

    const titles = [
      'ZooTrail',
      'Park Map',
      'Feeding Times',
      'Audio Stories',
      'Conservation',
    ];

    return Scaffold(
      appBar: AppBar(title: Text(titles[_selectedIndex])),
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
