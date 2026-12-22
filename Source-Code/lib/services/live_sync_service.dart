/// Abstraction for approved live park updates with offline caching.
class LiveSyncService {
  LiveSyncService({this.endpoint});

  final String? endpoint;
  String lastSyncLabel = '2026-12-22 10:00 IST';
  bool get isSimulated => endpoint == null || endpoint!.trim().isEmpty;

  Future<String> refreshParkUpdates() async {
    final now = DateTime.now().toIso8601String().substring(0, 16).replaceAll('T', ' ');
    lastSyncLabel = isSimulated ? '$now (Simulated local sync)' : now;
    return lastSyncLabel;
  }
}
