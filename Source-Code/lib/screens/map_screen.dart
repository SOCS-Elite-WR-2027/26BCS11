import 'package:flutter/material.dart';
import '../data/demo_park_data.dart';
import '../models/zootrail_models.dart';
import '../theme/zootrail_theme.dart';
import '../widgets/accessible_card.dart';

/// Zoomable and searchable park map with an accessible list alternative.
class MapScreen extends StatefulWidget {
  const MapScreen({
    super.key,
    required this.exhibits,
    required this.paths,
    required this.onSelectExhibit,
    this.highlightedRoute = const [],
  });

  final List<Exhibit> exhibits;
  final List<ParkPath> paths;
  final ValueChanged<Exhibit> onSelectExhibit;
  final List<String> highlightedRoute;

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  String _query = '';
  bool _showList = false;

  IconData _iconForCategory(ExhibitCategory cat) {
    switch (cat) {
      case ExhibitCategory.animal:
        return Icons.pets;
      case ExhibitCategory.entrance:
        return Icons.door_front_door_outlined;
      case ExhibitCategory.restroom:
        return Icons.wc;
      case ExhibitCategory.restArea:
        return Icons.chair_outlined;
      case ExhibitCategory.accessible:
        return Icons.accessible;
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtered = widget.exhibits.where((e) {
      if (_query.trim().isEmpty) return true;
      final q = _query.toLowerCase();
      return e.name.toLowerCase().contains(q) ||
          e.description.toLowerCase().contains(q) ||
          e.category.name.toLowerCase().contains(q);
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(ZooTrailTheme.spaceMd),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Search exhibits, restrooms, entrances...',
                  ),
                  onChanged: (v) => setState(() => _query = v),
                ),
              ),
              const SizedBox(width: ZooTrailTheme.spaceSm),
              IconButton.filledTonal(
                tooltip: _showList ? 'Show map view' : 'Show list view',
                onPressed: () => setState(() => _showList = !_showList),
                icon: Icon(_showList ? Icons.map_outlined : Icons.list),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: ZooTrailTheme.spaceMd),
          child: Row(
            children: [
              const Icon(Icons.info_outline, size: 16),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Fictional demo coordinates for ${DemoParkData.park.name}. Pinch to zoom.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: ZooTrailTheme.spaceSm),
        Expanded(
          child: _showList
              ? ListView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: ZooTrailTheme.spaceMd,
                  ),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final exh = filtered[index];
                    return AccessibleCard(
                      semanticLabel: '${exh.name}, ${exh.description}',
                      onTap: () => widget.onSelectExhibit(exh),
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(_iconForCategory(exh.category)),
                        title: Text(exh.name),
                        subtitle: Text(
                          '${exh.description}${exh.stepFree ? ' • Step-free' : ' • Steps'}',
                        ),
                        trailing: const Icon(Icons.chevron_right),
                      ),
                    );
                  },
                )
              : InteractiveViewer(
                  minScale: 0.8,
                  maxScale: 3.5,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final w = constraints.maxWidth;
                      final h = constraints.maxHeight;
                      return Stack(
                        children: [
                          Container(
                            width: w,
                            height: h,
                            color: Theme.of(context).colorScheme.surfaceContainerHighest,
                          ),
                          CustomPaint(
                            size: Size(w, h),
                            painter: _PathPainter(
                              exhibits: widget.exhibits,
                              paths: widget.paths,
                              highlightedRoute: widget.highlightedRoute,
                              color: Theme.of(context).colorScheme.outline,
                              highlightColor: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                          ...filtered.map(
                            (exh) => Positioned(
                              left: exh.x * w - 24,
                              top: exh.y * h - 24,
                              child: Semantics(
                                button: true,
                                label: '${exh.name} (${exh.category.name})',
                                child: Tooltip(
                                  message: exh.name,
                                  child: InkWell(
                                    onTap: () => widget.onSelectExhibit(exh),
                                    borderRadius: BorderRadius.circular(24),
                                    child: CircleAvatar(
                                      radius: 22,
                                      backgroundColor: widget.highlightedRoute.contains(exh.id)
                                          ? Theme.of(context).colorScheme.primary
                                          : Theme.of(context).colorScheme.secondaryContainer,
                                      child: Icon(
                                        _iconForCategory(exh.category),
                                        size: 20,
                                        color: widget.highlightedRoute.contains(exh.id)
                                            ? Theme.of(context).colorScheme.onPrimary
                                            : Theme.of(context).colorScheme.onSecondaryContainer,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
        ),
      ],
    );
  }
}

class _PathPainter extends CustomPainter {
  _PathPainter({
    required this.exhibits,
    required this.paths,
    required this.highlightedRoute,
    required this.color,
    required this.highlightColor,
  });

  final List<Exhibit> exhibits;
  final List<ParkPath> paths;
  final List<String> highlightedRoute;
  final Color color;
  final Color highlightColor;

  @override
  void paint(Canvas canvas, Size size) {
    final map = {for (final e in exhibits) e.id: e};
    final basePaint = Paint()
      ..color = color
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;
    final routePaint = Paint()
      ..color = highlightColor
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke;

    for (final p in paths) {
      if (!p.isPublic) continue;
      final a = map[p.fromId];
      final b = map[p.toId];
      if (a == null || b == null) continue;
      final isRoute = highlightedRoute.contains(p.fromId) &&
          highlightedRoute.contains(p.toId);
      canvas.drawLine(
        Offset(a.x * size.width, a.y * size.height),
        Offset(b.x * size.width, b.y * size.height),
        isRoute ? routePaint : basePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _PathPainter oldDelegate) =>
      oldDelegate.highlightedRoute != highlightedRoute;
}
