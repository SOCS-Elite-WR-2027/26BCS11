# ZooTrail

Offline-first Flutter & Dart mobile application for zoo and wildlife park visitors.

## Features
- **Visitor Dashboard**: Selected park, Animal of the Day, upcoming feeding sessions, interactive map shortcut, conservation highlights, and clear demo/offline status banners.
- **Interactive Park Map**: Zoomable/pannable park map with exhibit markers, public walking paths, restrooms, rest areas, accessible facilities, and a searchable list alternative.
- **Animal Profiles & Navigation**: Species name, habitat, conservation info, stories, fun facts, visitor safety guidance, and 5-tab Material 3 navigation (`Explore`, `Map`, `Feeding`, `Stories`, `Conserve`).
- **Offline-First Local Repository**: SQLite schema baseline and seeded fictional demo dataset (`Greenwood Wildlife Park (Demo)`).
- **Location & Visitor Route Planner**: Optional foreground location permission, public-path Dijkstra routing, path closure exclusion, staff-only exclusion, and step-free route preference.
- **Feeding Schedule & Keeper Management**: Status badges (`scheduled`, `delayed`, `cancelled`), sources, timestamps, and local demo keeper controls.
- **Feeding Alerts & Daily Animal**: Local reminder toggles with automatic cancellation when events are cancelled, and deterministic daily animal selection.
- **Audio Stories & Visit Planner**: No-autoplay audio story cards with transcripts, volume/seek controls, and personal visit itinerary with overlap detection.
- **Conservation & Privacy Controls**: Demo conservation projects, non-financial local pledges, external link confirmation, simulated live-sync status, child-friendly privacy defaults, and local data deletion.

## Project Structure
- `Source-Code/` — Flutter application root (`lib/`, `test/`, `android/`, `web/`)
- `docs/` — Setup report (`PROMPT_01_SETUP_REPORT.md`) and architecture (`PROMPT_02_ARCHITECTURE.md`)
- `apk/` — Release APK output (`apk/ZooTrail.apk` when built)
- `assets/screenshots/` — Documentation screenshots

## Setup & Verification
```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```

## Actual Test Results
- `flutter test` (`test/widget_test.dart` + `test/zootrail_audit_test.dart`): **8/8 tests passed** (design system smoke test, step-free route planning, closed/staff-only exclusion, optional location permission, reminder cancellation, daily animal determinism, pledge persistence/deletion, 5-tab navigation).

## Data Sources & Demo Limitations
- All park coordinates, animals, feeding times, audio scripts, and conservation partner entries are clearly labelled fictional demo data for offline testing.
- Production deployments should connect an approved backend for live updates and enforce server-side authentication for keeper actions.
