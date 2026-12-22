import '../models/zootrail_models.dart';

enum LocationPermissionState { notRequested, granted, denied }

class RouteResult {
  const RouteResult({
    required this.nodeIds,
    required this.totalDistanceMeters,
    required this.stepFree,
  });

  final List<String> nodeIds;
  final int totalDistanceMeters;
  final bool stepFree;

  bool get isFound => nodeIds.isNotEmpty;
}

/// Manages optional foreground location and safe public-path routing.
class LocationRouteService {
  LocationPermissionState permissionState = LocationPermissionState.notRequested;
  double? lastAccuracyMeters;
  String? manualLocationExhibitId;

  /// Requests foreground location only when the visitor explicitly opts in.
  LocationPermissionState requestForegroundPermission({required bool grant}) {
    permissionState = grant
        ? LocationPermissionState.granted
        : LocationPermissionState.denied;
    if (grant) {
      lastAccuracyMeters = 8.0; // Simulated demo accuracy
    } else {
      lastAccuracyMeters = null;
    }
    return permissionState;
  }

  void setManualLocation(String exhibitId) {
    manualLocationExhibitId = exhibitId;
  }

  /// Plans a shortest public walking route using Dijkstra's algorithm.
  ///
  /// Strictly excludes closed paths, non-public paths, staff-only areas,
  /// and (when [stepFreeOnly] is true) paths with steps.
  RouteResult planRoute({
    required List<Exhibit> exhibits,
    required List<ParkPath> paths,
    required String startId,
    required String endId,
    bool stepFreeOnly = false,
  }) {
    final exhibitMap = {for (final e in exhibits) e.id: e};
    final start = exhibitMap[startId];
    final end = exhibitMap[endId];
    if (start == null || end == null || start.isStaffOnly || end.isStaffOnly) {
      return RouteResult(nodeIds: const [], totalDistanceMeters: 0, stepFree: stepFreeOnly);
    }

    final adjacency = <String, List<_Edge>>{};
    for (final p in paths) {
      if (!p.isPublic || p.isClosed) continue;
      if (stepFreeOnly && !p.stepFree) continue;
      final a = exhibitMap[p.fromId];
      final b = exhibitMap[p.toId];
      if (a == null || b == null || a.isStaffOnly || b.isStaffOnly) continue;

      adjacency.putIfAbsent(p.fromId, () => []).add(_Edge(p.toId, p.distanceMeters, p.stepFree));
      adjacency.putIfAbsent(p.toId, () => []).add(_Edge(p.fromId, p.distanceMeters, p.stepFree));
    }

    final dist = <String, int>{startId: 0};
    final prev = <String, String?>{startId: null};
    final unvisited = <String>{for (final e in exhibits) if (!e.isStaffOnly) e.id};

    while (unvisited.isNotEmpty) {
      String? current;
      int? best;
      for (final node in unvisited) {
        final d = dist[node];
        if (d != null && (best == null || d < best)) {
          best = d;
          current = node;
        }
      }
      if (current == null || current == endId) break;
      unvisited.remove(current);

      for (final edge in adjacency[current] ?? const <_Edge>[]) {
        if (!unvisited.contains(edge.to)) continue;
        final alt = best! + edge.weight;
        if (dist[edge.to] == null || alt < dist[edge.to]!) {
          dist[edge.to] = alt;
          prev[edge.to] = current;
        }
      }
    }

    if (!dist.containsKey(endId)) {
      return RouteResult(nodeIds: const [], totalDistanceMeters: 0, stepFree: stepFreeOnly);
    }

    final route = <String>[];
    String? cur = endId;
    while (cur != null) {
      route.add(cur);
      cur = prev[cur];
    }

    return RouteResult(
      nodeIds: route.reversed.toList(),
      totalDistanceMeters: dist[endId]!,
      stepFree: stepFreeOnly,
    );
  }
}

class _Edge {
  const _Edge(this.to, this.weight, this.stepFree);
  final String to;
  final int weight;
  final bool stepFree;
}
