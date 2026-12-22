import 'package:flutter/material.dart';
import 'theme/zootrail_theme.dart';
import 'widgets/data_status_banner.dart';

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
        body: const Padding(
          padding: EdgeInsets.all(ZooTrailTheme.spaceMd),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DataStatusBanner(
                isDemoData: true,
                isOffline: false,
                lastUpdatedLabel: '2026-12-22',
              ),
              SizedBox(height: ZooTrailTheme.spaceMd),
              Text('Accessible wildlife park design system ready.'),
            ],
          ),
        ),
      ),
    );
  }
}
