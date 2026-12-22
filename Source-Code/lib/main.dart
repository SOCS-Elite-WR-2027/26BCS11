import 'package:flutter/material.dart';
import 'screens/dashboard_screen.dart';
import 'theme/zootrail_theme.dart';

void main() {
  runApp(const ZooTrailApp());
}

class ZooTrailApp extends StatelessWidget {
  const ZooTrailApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ZooTrail',
      debugShowCheckedModeBanner: false,
      theme: ZooTrailTheme.light(),
      darkTheme: ZooTrailTheme.dark(),
      home: Scaffold(
        appBar: AppBar(title: const Text('ZooTrail')),
        body: DashboardScreen(
          onOpenMap: () {},
          onOpenFeeding: () {},
          onOpenConservation: () {},
          onOpenAnimal: (_) {},
        ),
      ),
    );
  }
}
