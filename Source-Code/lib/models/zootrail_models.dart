enum FeedingStatus { scheduled, delayed, cancelled }

enum ExhibitCategory { animal, entrance, restroom, restArea, accessible }

class Park {
  const Park({
    required this.id,
    required this.name,
    required this.location,
    required this.timezone,
    required this.isDemoData,
    required this.lastUpdated,
  });

  final String id;
  final String name;
  final String location;
  final String timezone;
  final bool isDemoData;
  final String lastUpdated;
}

class Exhibit {
  const Exhibit({
    required this.id,
    required this.parkId,
    required this.name,
    required this.category,
    required this.x,
    required this.y,
    required this.description,
    this.stepFree = true,
    this.isStaffOnly = false,
  });

  final String id;
  final String parkId;
  final String name;
  final ExhibitCategory category;
  final double x;
  final double y;
  final String description;
  final bool stepFree;
  final bool isStaffOnly;
}

class ParkPath {
  const ParkPath({
    required this.id,
    required this.fromId,
    required this.toId,
    required this.distanceMeters,
    this.stepFree = true,
    this.isClosed = false,
    this.isPublic = true,
  });

  final String id;
  final String fromId;
  final String toId;
  final int distanceMeters;
  final bool stepFree;
  final bool isClosed;
  final bool isPublic;
}

class AnimalProfile {
  const AnimalProfile({
    required this.id,
    required this.exhibitId,
    required this.commonName,
    required this.scientificName,
    required this.habitat,
    required this.conservationStatus,
    required this.story,
    required this.funFact,
    required this.safetyTip,
    required this.licenseNote,
  });

  final String id;
  final String exhibitId;
  final String commonName;
  final String scientificName;
  final String habitat;
  final String conservationStatus;
  final String story;
  final String funFact;
  final String safetyTip;
  final String licenseNote;
}

class FeedingEvent {
  const FeedingEvent({
    required this.id,
    required this.exhibitId,
    required this.animalId,
    required this.title,
    required this.time,
    required this.status,
    required this.source,
    required this.lastUpdated,
  });

  final String id;
  final String exhibitId;
  final String animalId;
  final String title;
  final String time;
  final FeedingStatus status;
  final String source;
  final String lastUpdated;

  FeedingEvent copyWith({
    String? title,
    String? time,
    FeedingStatus? status,
    String? source,
    String? lastUpdated,
  }) {
    return FeedingEvent(
      id: id,
      exhibitId: exhibitId,
      animalId: animalId,
      title: title ?? this.title,
      time: time ?? this.time,
      status: status ?? this.status,
      source: source ?? this.source,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}

class AudioStory {
  const AudioStory({
    required this.id,
    required this.animalId,
    required this.title,
    required this.durationSeconds,
    required this.transcript,
    required this.license,
  });

  final String id;
  final String animalId;
  final String title;
  final int durationSeconds;
  final String transcript;
  final String license;
}

class ConservationProject {
  const ConservationProject({
    required this.id,
    required this.title,
    required this.organisation,
    required this.purpose,
    required this.source,
    required this.officialUrl,
    required this.lastUpdated,
    this.isDemoData = true,
  });

  final String id;
  final String title;
  final String organisation;
  final String purpose;
  final String source;
  final String officialUrl;
  final String lastUpdated;
  final bool isDemoData;
}

class VisitorPledge {
  const VisitorPledge({
    required this.id,
    required this.projectId,
    required this.pledgeText,
    required this.createdAt,
  });

  final String id;
  final String projectId;
  final String pledgeText;
  final String createdAt;
}
