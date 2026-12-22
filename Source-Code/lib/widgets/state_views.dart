import 'package:flutter/material.dart';
import '../theme/zootrail_theme.dart';

class ZooLoadingView extends StatelessWidget {
  const ZooLoadingView({super.key, this.message = 'Loading park data...'});
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(ZooTrailTheme.spaceLg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: ZooTrailTheme.spaceMd),
            Text(message, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class ZooEmptyView extends StatelessWidget {
  const ZooEmptyView({
    super.key,
    required this.title,
    required this.message,
    this.icon = Icons.park_outlined,
  });

  final String title;
  final String message;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(ZooTrailTheme.spaceLg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: ZooTrailTheme.spaceMd),
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: ZooTrailTheme.spaceSm),
            Text(message, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class ZooErrorView extends StatelessWidget {
  const ZooErrorView({
    super.key,
    required this.message,
    this.onRetry,
  });

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(ZooTrailTheme.spaceLg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              size: 48,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: ZooTrailTheme.spaceMd),
            Text(message, textAlign: TextAlign.center),
            if (onRetry != null) ...[
              const SizedBox(height: ZooTrailTheme.spaceMd),
              FilledButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Try again'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
