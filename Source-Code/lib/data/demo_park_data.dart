import '../models/zootrail_models.dart';

/// Clearly labelled fictional park dataset for offline testing and demos.
class DemoParkData {
  static const Park park = Park(
    id: 'park_greenwood_demo',
    name: 'Greenwood Wildlife Park (Demo)',
    location: 'Fictional Sanctuary Grounds',
    timezone: 'Asia/Kolkata',
    isDemoData: true,
    lastUpdated: '2026-12-22 10:00 IST',
  );

  static const List<Exhibit> exhibits = [
    Exhibit(
      id: 'exh_entrance',
      parkId: 'park_greenwood_demo',
      name: 'Main Gate Entrance',
      category: ExhibitCategory.entrance,
      x: 0.15,
      y: 0.85,
      description: 'Visitor welcome plaza, stroller hire, and tactile map.',
    ),
    Exhibit(
      id: 'exh_tiger',
      parkId: 'park_greenwood_demo',
      name: 'Bengal Tiger Trail',
      category: ExhibitCategory.animal,
      x: 0.35,
      y: 0.55,
      description: 'Shaded bamboo habitat with glass viewing windows.',
    ),
    Exhibit(
      id: 'exh_elephant',
      parkId: 'park_greenwood_demo',
      name: 'Asian Elephant Valley',
      category: ExhibitCategory.animal,
      x: 0.72,
      y: 0.42,
      description: 'Open meadow and bathing pool for Asian elephants.',
    ),
    Exhibit(
      id: 'exh_macaw',
      parkId: 'park_greenwood_demo',
      name: 'Rainforest Aviary',
      category: ExhibitCategory.animal,
      x: 0.52,
      y: 0.22,
      description: 'Walk-through canopy exhibit with native and tropical birds.',
      stepFree: false,
    ),
    Exhibit(
      id: 'exh_restroom',
      parkId: 'park_greenwood_demo',
      name: 'Central Restrooms',
      category: ExhibitCategory.restroom,
      x: 0.45,
      y: 0.68,
      description: 'Accessible restrooms, baby changing, and water refill.',
    ),
    Exhibit(
      id: 'exh_rest',
      parkId: 'park_greenwood_demo',
      name: 'Banyan Rest Pavilion',
      category: ExhibitCategory.restArea,
      x: 0.62,
      y: 0.72,
      description: 'Shaded seating area with step-free ramps.',
    ),
    Exhibit(
      id: 'exh_accessible',
      parkId: 'park_greenwood_demo',
      name: 'Mobility Support Hub',
      category: ExhibitCategory.accessible,
      x: 0.28,
      y: 0.80,
      description: 'Wheelchair loan, sensory bags, and quiet room.',
    ),
  ];

  static const List<ParkPath> paths = [
    ParkPath(
      id: 'path_gate_hub',
      fromId: 'exh_entrance',
      toId: 'exh_accessible',
      distanceMeters: 60,
    ),
    ParkPath(
      id: 'path_gate_restroom',
      fromId: 'exh_entrance',
      toId: 'exh_restroom',
      distanceMeters: 140,
    ),
    ParkPath(
      id: 'path_hub_tiger',
      fromId: 'exh_accessible',
      toId: 'exh_tiger',
      distanceMeters: 180,
    ),
    ParkPath(
      id: 'path_restroom_tiger',
      fromId: 'exh_restroom',
      toId: 'exh_tiger',
      distanceMeters: 120,
    ),
    ParkPath(
      id: 'path_restroom_rest',
      fromId: 'exh_restroom',
      toId: 'exh_rest',
      distanceMeters: 110,
    ),
    ParkPath(
      id: 'path_rest_elephant',
      fromId: 'exh_rest',
      toId: 'exh_elephant',
      distanceMeters: 210,
    ),
    ParkPath(
      id: 'path_tiger_aviary',
      fromId: 'exh_tiger',
      toId: 'exh_macaw',
      distanceMeters: 160,
      stepFree: false,
    ),
    ParkPath(
      id: 'path_elephant_aviary',
      fromId: 'exh_elephant',
      toId: 'exh_macaw',
      distanceMeters: 170,
    ),
  ];

  static const List<AnimalProfile> animals = [
    AnimalProfile(
      id: 'ani_bengal_tiger',
      exhibitId: 'exh_tiger',
      commonName: 'Bengal Tiger',
      scientificName: 'Panthera tigris tigris',
      habitat: 'Tropical forests, mangroves, and grasslands',
      conservationStatus: 'Endangered (Demo info)',
      story:
          'Rani prefers morning patrol loops along the bamboo ridge before resting beside the shaded pool.',
      funFact: 'Every tiger has a unique stripe pattern, much like a human fingerprint.',
      safetyTip: 'Stay behind viewing barriers and keep voices calm; never tap on glass.',
      licenseNote: 'Original demo text for ZooTrail.',
    ),
    AnimalProfile(
      id: 'ani_asian_elephant',
      exhibitId: 'exh_elephant',
      commonName: 'Asian Elephant',
      scientificName: 'Elephas maximus',
      habitat: 'Scrub forests and grassy valleys across South Asia',
      conservationStatus: 'Endangered (Demo info)',
      story:
          'The herd gathers near the bathing pool each afternoon to cool off and dust their skin with dry soil.',
      funFact: 'An elephant trunk contains tens of thousands of individual muscles.',
      safetyTip: 'Never throw food or objects into the valley enclosure.',
      licenseNote: 'Original demo text for ZooTrail.',
    ),
    AnimalProfile(
      id: 'ani_scarlet_macaw',
      exhibitId: 'exh_macaw',
      commonName: 'Scarlet Macaw',
      scientificName: 'Ara macao',
      habitat: 'Humid evergreen rainforest canopies',
      conservationStatus: 'Least Concern (Demo info)',
      story:
          'Listen for soft chattering in the upper branches as pairs share seeds and preen together.',
      funFact: 'Macaws use their strong beaks as a third foot when climbing branches.',
      safetyTip: 'Move slowly inside the aviary and never attempt to touch or feed birds.',
      licenseNote: 'Original demo text for ZooTrail.',
    ),
  ];

  static const List<FeedingEvent> feedingEvents = [
    FeedingEvent(
      id: 'feed_tiger_am',
      exhibitId: 'exh_tiger',
      animalId: 'ani_bengal_tiger',
      title: 'Morning Enrichment & Feeding (Demo)',
      time: '10:30',
      status: FeedingStatus.scheduled,
      source: 'Demo Keeper Schedule',
      lastUpdated: '2026-12-22 09:00 IST',
    ),
    FeedingEvent(
      id: 'feed_elephant_pm',
      exhibitId: 'exh_elephant',
      animalId: 'ani_asian_elephant',
      title: 'Fruit & Browse Session (Demo)',
      time: '13:00',
      status: FeedingStatus.delayed,
      source: 'Demo Keeper Schedule',
      lastUpdated: '2026-12-22 09:45 IST',
    ),
    FeedingEvent(
      id: 'feed_macaw_pm',
      exhibitId: 'exh_macaw',
      animalId: 'ani_scarlet_macaw',
      title: 'Canopy Seed Scatter (Demo)',
      time: '15:30',
      status: FeedingStatus.scheduled,
      source: 'Demo Keeper Schedule',
      lastUpdated: '2026-12-22 09:00 IST',
    ),
  ];

  static const List<AudioStory> audioStories = [
    AudioStory(
      id: 'story_tiger_trail',
      animalId: 'ani_bengal_tiger',
      title: 'Quiet Steps on the Bamboo Trail',
      durationSeconds: 95,
      transcript:
          'Welcome to the Bengal Tiger Trail. Early in the morning, padded paws move silently over fallen leaves. Tigers are solitary explorers who rely on camouflage and patience.',
      license: 'Original script by ZooTrail (demo audio)',
    ),
    AudioStory(
      id: 'story_elephant_valley',
      animalId: 'ani_asian_elephant',
      title: 'Waterholes and Memory',
      durationSeconds: 120,
      transcript:
          'Asian elephants travel in close family groups led by an experienced matriarch. They use low rumbles that travel through the ground to stay in touch across the valley.',
      license: 'Original script by ZooTrail (demo audio)',
    ),
  ];

  static const List<ConservationProject> conservationProjects = [
    ConservationProject(
      id: 'cons_corridors',
      title: 'Forest Corridor Restoration (Demo)',
      organisation: 'Greenwood Wildlife Trust (Demo Partner)',
      purpose: 'Reconnects fragmented habitats so elephants and tigers can travel safely.',
      source: 'Demo Conservation Catalogue',
      officialUrl: 'https://www.worldwildlife.org/',
      lastUpdated: '2026-12-22',
      isDemoData: true,
    ),
    ConservationProject(
      id: 'cons_pollinators',
      title: 'Community Native Plant Gardens (Demo)',
      organisation: 'Local Biodiversity Network (Demo Partner)',
      purpose: 'Helps schools plant native trees and nectar flowers for local birds.',
      source: 'Demo Conservation Catalogue',
      officialUrl: 'https://www.iucn.org/',
      lastUpdated: '2026-12-22',
      isDemoData: true,
    ),
  ];

  /// Deterministic daily animal selection using the park's local date.
  static AnimalProfile animalOfTheDay(DateTime localDate) {
    final daySeed = localDate.year * 1000 + localDate.month * 31 + localDate.day;
    return animals[daySeed % animals.length];
  }
}
