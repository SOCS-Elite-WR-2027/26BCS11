import 'package:flutter/material.dart';
import 'app.dart';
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
      home: const ZooTrailShell(),
    );
  }
}
