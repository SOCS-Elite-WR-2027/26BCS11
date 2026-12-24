import 'package:flutter/material.dart';
import '../theme/zootrail_theme.dart';

/// Clearly communicates whether displayed content is demo/offline and when updated.
class DataStatusBanner extends StatelessWidget {
  const DataStatusBanner({
    super.key,
    required this.isDemoData,
    required this.isOffline,
    required this.lastUpdatedLabel,
  });

  final bool isDemoData;
  final bool isOffline;
  final String lastUpdatedLabel;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final parts = <String>[
      if (isDemoData) 'Demo data',
      if (isOffline) 'Offline mode',
      'Updated $lastUpdatedLabel',
    ];
    final message = parts.join(' • ');

    return Semantics(
      label: 'Data status: $message',
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: ZooTrailTheme.spaceMd,
          vertical: ZooTrailTheme.spaceSm,
        ),
        decoration: BoxDecoration(
          color: isOffline
              ? scheme.errorContainer
              : scheme.secondaryContainer,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(
              isOffline ? Icons.cloud_off : Icons.info_outline,
              size: 18,
              color: isOffline
                  ? scheme.onErrorContainer
                  : scheme.onSecondaryContainer,
            ),
            const SizedBox(width: ZooTrailTheme.spaceSm),
            Expanded(
              child: Text(
                message,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isOffline
                          ? scheme.onErrorContainer
                          : scheme.onSecondaryContainer,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
