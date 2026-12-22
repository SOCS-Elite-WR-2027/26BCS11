import '../models/zootrail_models.dart';
import 'demo_park_data.dart';

/// SQLite schema definition and offline-first repository for ZooTrail.
///
/// The SQL DDL statements in [createTableStatements] define the relational
/// tables and migration baseline (v1). The repository provides immediate
/// offline access seeded with [DemoParkData].
class ZooTrailDatabase {
  ZooTrailDatabase._();
  static final ZooTrailDatabase instance = ZooTrailDatabase._();

  static const int schemaVersion = 1;

  static const List<String> createTableStatements = [
    '''
    CREATE TABLE IF NOT EXISTS parks (
      id TEXT PRIMARY KEY,
      name TEXT NOT NULL,
      location TEXT NOT NULL,
      timezone TEXT NOT NULL,
      is_demo_data INTEGER NOT NULL,
      last_updated TEXT NOT NULL
    );
    ''',
    '''
    CREATE TABLE IF NOT EXISTS exhibits (
      id TEXT PRIMARY KEY,
      park_id TEXT NOT NULL,
      name TEXT NOT NULL,
      category TEXT NOT NULL,
      x REAL NOT NULL,
      y REAL NOT NULL,
      description TEXT NOT NULL,
      step_free INTEGER NOT NULL DEFAULT 1,
      is_staff_only INTEGER NOT NULL DEFAULT 0
    );
    ''',
    '''
    CREATE TABLE IF NOT EXISTS paths (
      id TEXT PRIMARY KEY,
      from_id TEXT NOT NULL,
      to_id TEXT NOT NULL,
      distance_meters INTEGER NOT NULL,
      step_free INTEGER NOT NULL DEFAULT 1,
      is_closed INTEGER NOT NULL DEFAULT 0,
      is_public INTEGER NOT NULL DEFAULT 1
    );
    ''',
    '''
    CREATE TABLE IF NOT EXISTS animals (
      id TEXT PRIMARY KEY,
      exhibit_id TEXT NOT NULL,
      common_name TEXT NOT NULL,
      scientific_name TEXT NOT NULL,
      habitat TEXT NOT NULL,
      conservation_status TEXT NOT NULL,
      story TEXT NOT NULL,
      fun_fact TEXT NOT NULL,
      safety_tip TEXT NOT NULL,
      license_note TEXT NOT NULL
    );
    ''',
    '''
    CREATE TABLE IF NOT EXISTS feeding_events (
      id TEXT PRIMARY KEY,
      exhibit_id TEXT NOT NULL,
      animal_id TEXT NOT NULL,
      title TEXT NOT NULL,
      time TEXT NOT NULL,
      status TEXT NOT NULL,
      source TEXT NOT NULL,
      last_updated TEXT NOT NULL
    );
    ''',
    '''
    CREATE TABLE IF NOT EXISTS audio_stories (
      id TEXT PRIMARY KEY,
      animal_id TEXT NOT NULL,
      title TEXT NOT NULL,
      duration_seconds INTEGER NOT NULL,
      transcript TEXT NOT NULL,
      license TEXT NOT NULL
    );
    ''',
    '''
    CREATE TABLE IF NOT EXISTS pledges (
      id TEXT PRIMARY KEY,
      project_id TEXT NOT NULL,
      pledge_text TEXT NOT NULL,
      created_at TEXT NOT NULL
    );
    ''',
  ];

  bool _initialized = false;
  late List<FeedingEvent> _feedingEvents;
  late List<VisitorPledge> _pledges;
  late List<String> _itineraryIds;

  void ensureInitialized() {
    if (_initialized) return;
    _feedingEvents = List<FeedingEvent>.from(DemoParkData.feedingEvents);
    _pledges = <VisitorPledge>[];
    _itineraryIds = <String>[];
    _initialized = true;
  }

  Park get park => DemoParkData.park;
  List<Exhibit> get exhibits => DemoParkData.exhibits;
  List<ParkPath> get paths => DemoParkData.paths;
  List<AnimalProfile> get animals => DemoParkData.animals;
  List<AudioStory> get stories => DemoParkData.audioStories;
  List<ConservationProject> get projects => DemoParkData.conservationProjects;

  List<FeedingEvent> get feedingEvents {
    ensureInitialized();
    return List.unmodifiable(_feedingEvents);
  }

  void upsertFeedingEvent(FeedingEvent event) {
    ensureInitialized();
    final idx = _feedingEvents.indexWhere((e) => e.id == event.id);
    if (idx >= 0) {
      _feedingEvents[idx] = event;
    } else {
      _feedingEvents.add(event);
    }
  }

  List<VisitorPledge> get pledges {
    ensureInitialized();
    return List.unmodifiable(_pledges);
  }

  void addPledge(VisitorPledge pledge) {
    ensureInitialized();
    _pledges.insert(0, pledge);
  }

  List<String> get itineraryIds {
    ensureInitialized();
    return List.unmodifiable(_itineraryIds);
  }

  void toggleItineraryItem(String id) {
    ensureInitialized();
    if (_itineraryIds.contains(id)) {
      _itineraryIds.remove(id);
    } else {
      _itineraryIds.add(id);
    }
  }

  /// Clears all user-generated local data (pledges, itinerary).
  void clearLocalUserData() {
    ensureInitialized();
    _pledges.clear();
    _itineraryIds.clear();
  }
}
