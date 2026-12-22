import 'package:flutter_test/flutter_test.dart';
import 'package:zootrail/data/demo_park_data.dart';
import 'package:zootrail/data/zootrail_database.dart';
import 'package:zootrail/main.dart';
import 'package:zootrail/models/zootrail_models.dart';
import 'package:zootrail/services/location_route_service.dart';
import 'package:zootrail/services/notification_service.dart';

void main() {
  test('Route planner finds public path and respects step-free filter', () {
    final service = LocationRouteService();
    final route = service.planRoute(
      exhibits: DemoParkData.exhibits,
      paths: DemoParkData.paths,
      startId: 'exh_entrance',
      endId: 'exh_macaw',
      stepFreeOnly: true,
    );
    expect(route.isFound, isTrue);
    expect(route.stepFree, isTrue);
    expect(route.nodeIds.first, 'exh_entrance');
    expect(route.nodeIds.last, 'exh_macaw');
  });

  test('Route planner excludes closed paths and staff-only exhibits', () {
    final service = LocationRouteService();
    final closedPaths = DemoParkData.paths
        .map((p) => ParkPath(
              id: p.id,
              fromId: p.fromId,
              toId: p.toId,
              distanceMeters: p.distanceMeters,
              stepFree: p.stepFree,
              isClosed: p.id == 'path_gate_hub' || p.id == 'path_gate_restroom',
              isPublic: p.isPublic,
            ))
        .toList();
    final blocked = service.planRoute(
      exhibits: DemoParkData.exhibits,
      paths: closedPaths,
      startId: 'exh_entrance',
      endId: 'exh_tiger',
    );
    expect(blocked.isFound, isFalse);

    final staffOnly = [
      ...DemoParkData.exhibits,
      const Exhibit(
        id: 'exh_staff',
        parkId: 'park_greenwood_demo',
        name: 'Keeper Gate',
        category: ExhibitCategory.entrance,
        x: 0.1,
        y: 0.1,
        description: 'Staff only',
        isStaffOnly: true,
      ),
    ];
    final denied = service.planRoute(
      exhibits: staffOnly,
      paths: DemoParkData.paths,
      startId: 'exh_entrance',
      endId: 'exh_staff',
    );
    expect(denied.isFound, isFalse);
  });

  test('Location permission is optional and defaults to notRequested', () {
    final service = LocationRouteService();
    expect(service.permissionState, LocationPermissionState.notRequested);
    expect(
      service.requestForegroundPermission(grant: true),
      LocationPermissionState.granted,
    );
    expect(service.lastAccuracyMeters, isNotNull);
  });

  test('Notifications cancel automatically when feeding event is cancelled', () {
    final notifications = NotificationService();
    final event = DemoParkData.feedingEvents.first;
    expect(notifications.toggleReminder(event), isTrue);
    expect(notifications.activeReminderIds.contains(event.id), isTrue);

    notifications.syncEventUpdate(event.copyWith(status: FeedingStatus.cancelled));
    expect(notifications.activeReminderIds.contains(event.id), isFalse);
  });

  test('Daily animal selection is deterministic for local date', () {
    final d = DateTime(2026, 12, 22);
    final a1 = NotificationService.selectDailyAnimal(DemoParkData.animals, d);
    final a2 = NotificationService.selectDailyAnimal(DemoParkData.animals, d);
    expect(a1?.id, a2?.id);
    expect(NotificationService.selectDailyAnimal(const [], d), isNull);
  });

  test('Database persists pledges and clears local user data', () {
    final db = ZooTrailDatabase.instance;
    db.ensureInitialized();
    db.clearLocalUserData();
    db.addPledge(const VisitorPledge(
      id: 'pledge_test_1',
      projectId: 'cons_corridors',
      pledgeText: 'Stay on marked trails',
      createdAt: '2026-12-22',
    ));
    expect(db.pledges.length, 1);
    db.clearLocalUserData();
    expect(db.pledges, isEmpty);
  });

  testWidgets('Bottom navigation switches across all 5 ZooTrail tabs', (tester) async {
    await tester.pumpWidget(const ZooTrailApp());
    expect(find.text('Explore'), findsOneWidget);
    for (final label in ['Map', 'Feeding', 'Stories', 'Conserve']) {
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
    }
    expect(find.text('Conservation Projects'), findsOneWidget);
  });
}
