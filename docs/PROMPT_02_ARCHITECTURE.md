# ZooTrail — Requirements and Application Architecture

## 1. Purpose & Audience
ZooTrail is an offline-first Flutter application for zoo and wildlife park visitors. It provides an interactive park map, feeding schedules, animal-of-the-day stories, audio stories, a personal visit itinerary, and conservation highlights.

All fictional sample content in this build is explicitly flagged with `isDemoData = true` and displays a last-updated timestamp so visitors can distinguish demo data from verified live park information.

## 2. Functional Requirements
1. **Interactive Park Map**: Zoomable/pannable map with exhibit markers, public walking paths, entrances, restrooms, rest areas, accessible facilities, and a searchable list alternative.
2. **Feeding Schedules & Keeper Management**: Exhibit names, times, statuses (`scheduled`, `delayed`, `cancelled`), data source, and last-updated timestamp. Local demo keeper role allows adding, editing, and cancelling events.
3. **Animal of the Day & Profiles**: Daily animal selected by the park's local date, species info, habitat, conservation status, fun facts, visitor safety guidance, and offline fallback.
4. **Audio Stories**: Play, pause, seek, volume control, text transcripts, no autoplay, and interruption handling.
5. **Visitor Itinerary & Route Planner**: Save exhibits and feeding sessions, detect time overlaps, request foreground location only when needed, support step-free routing along public paths, and never route through enclosures or staff-only areas.
6. **Conservation & Pledges**: Conservation project cards with purpose, verified organisation, source, update date, optional non-financial local pledges, and confirmed external links to official donation pages.
7. **Live Updates, Privacy & Wildlife Safety**: Cached backend interface, simulated update labeling when unconfigured, location/notification controls, local data deletion, and child-friendly privacy defaults.

## 3. Architecture

```text
Source-Code/lib/
├── main.dart
├── app.dart
├── theme/
│   └── zootrail_theme.dart          # Material 3 light/dark accessible design system
├── models/
│   └── zootrail_models.dart         # Immutable domain models with stable IDs
├── data/
│   ├── demo_park_data.dart          # Clearly labelled fictional demo dataset
│   └── zootrail_database.dart       # SQLite schema, migrations, offline repository
├── services/
│   ├── location_route_service.dart  # Foreground location + step-free public path routing
│   ├── notification_service.dart    # Local feeding reminders + cancellation
│   ├── audio_story_service.dart     # Audio playback controller (no autoplay)
│   └── live_sync_service.dart       # Backend interface + cached/simulated sync
├── widgets/
│   ├── data_status_banner.dart      # Demo / offline / last-updated indicator
│   ├── accessible_card.dart         # High-contrast, large-touch-target card
│   └── state_views.dart             # Loading, empty, error, offline views
└── screens/
    ├── dashboard_screen.dart
    ├── map_screen.dart
    ├── animal_detail_screen.dart
    ├── feeding_screen.dart
    ├── stories_screen.dart
    ├── conservation_screen.dart
    └── privacy_settings_screen.dart
```

## 4. Stable IDs & Core Data Models

| Entity | Stable ID Format | Key Fields |
| :--- | :--- | :--- |
| `Park` | `park_<slug>` | `id`, `name`, `timezone`, `isDemoData`, `lastUpdated` |
| `Exhibit` | `exh_<slug>` | `id`, `parkId`, `name`, `x`, `y`, `category`, `stepFree`, `isStaffOnly` |
| `ParkPath` | `path_<slug>` | `id`, `fromId`, `toId`, `distanceMeters`, `stepFree`, `isClosed`, `isPublic` |
| `AnimalProfile` | `ani_<slug>` | `id`, `exhibitId`, `commonName`, `scientificName`, `habitat`, `conservationStatus`, `story`, `funFact`, `safetyTip` |
| `FeedingEvent` | `feed_<slug>` | `id`, `exhibitId`, `animalId`, `title`, `time`, `status`, `source`, `lastUpdated` |
| `AudioStory` | `story_<slug>` | `id`, `animalId`, `title`, `durationSeconds`, `transcript`, `license` |
| `ConservationProject` | `cons_<slug>` | `id`, `title`, `organisation`, `purpose`, `source`, `officialUrl`, `lastUpdated`, `isDemoData` |
| `VisitorPledge` | `pledge_<uuid>` | `id`, `projectId`, `pledgeText`, `createdAt` |

## 5. Offline & Safety Principles
- Local SQLite persistence keeps all essential park content available offline.
- Every route planner edge checks `isPublic && !isClosed` (and `stepFree` when requested).
- No sensitive animal coordinates, no financial card collection, and explicit wildlife safety reminders on animal profiles.
