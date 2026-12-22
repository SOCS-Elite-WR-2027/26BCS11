import '../models/zootrail_models.dart';

/// Optional local feeding reminder manager and daily animal selector.
class NotificationService {
  bool notificationsEnabled = true;
  final Map<String, FeedingEvent> _scheduledReminders = {};

  Set<String> get activeReminderIds =>
      Set.unmodifiable(_scheduledReminders.keys);

  /// Toggles a reminder for [event]. Cancelled events cannot be scheduled.
  bool toggleReminder(FeedingEvent event) {
    if (!notificationsEnabled || event.status == FeedingStatus.cancelled) {
      _scheduledReminders.remove(event.id);
      return false;
    }
    if (_scheduledReminders.containsKey(event.id)) {
      _scheduledReminders.remove(event.id);
      return false;
    }
    _scheduledReminders[event.id] = event;
    return true;
  }

  /// Synchronizes stored reminders when a feeding event changes or is cancelled.
  void syncEventUpdate(FeedingEvent updated) {
    if (!_scheduledReminders.containsKey(updated.id)) return;
    if (updated.status == FeedingStatus.cancelled) {
      _scheduledReminders.remove(updated.id);
    } else {
      _scheduledReminders[updated.id] = updated;
    }
  }

  void cancelAll() => _scheduledReminders.clear();

  /// Deterministic daily animal selection using the park's local date.
  static AnimalProfile? selectDailyAnimal(
    List<AnimalProfile> animals,
    DateTime localDate,
  ) {
    if (animals.isEmpty) return null;
    final key = localDate.year * 1000 + localDate.month * 31 + localDate.day;
    return animals[key % animals.length];
  }
}
