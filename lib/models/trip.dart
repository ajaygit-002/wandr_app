/// Represents a user-planned trip.
class Trip {
  final String id;
  final String title;
  final String coverImageUrl;
  final DateTime startDate;
  final DateTime endDate;
  final double budget;
  final List<ItineraryDay> itinerary;
  final List<ChecklistItem> checklist;
  final List<String> destinationIds;
  final String notes;

  const Trip({
    required this.id,
    required this.title,
    required this.coverImageUrl,
    required this.startDate,
    required this.endDate,
    required this.budget,
    this.itinerary = const [],
    this.checklist = const [],
    this.destinationIds = const [],
    this.notes = '',
  });

  /// Trip duration in days.
  int get durationDays => endDate.difference(startDate).inDays + 1;

  /// Whether the trip is upcoming or in the past.
  bool get isUpcoming => startDate.isAfter(DateTime.now());
  bool get isPast => endDate.isBefore(DateTime.now());
  bool get isOngoing =>
      DateTime.now().isAfter(startDate) && DateTime.now().isBefore(endDate);

  Trip copyWith({
    String? id,
    String? title,
    String? coverImageUrl,
    DateTime? startDate,
    DateTime? endDate,
    double? budget,
    List<ItineraryDay>? itinerary,
    List<ChecklistItem>? checklist,
    List<String>? destinationIds,
    String? notes,
  }) {
    return Trip(
      id: id ?? this.id,
      title: title ?? this.title,
      coverImageUrl: coverImageUrl ?? this.coverImageUrl,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      budget: budget ?? this.budget,
      itinerary: itinerary ?? this.itinerary,
      checklist: checklist ?? this.checklist,
      destinationIds: destinationIds ?? this.destinationIds,
      notes: notes ?? this.notes,
    );
  }
}

/// A single day in a trip itinerary.
class ItineraryDay {
  final int dayNumber;
  final DateTime date;
  final List<ItineraryActivity> activities;

  const ItineraryDay({
    required this.dayNumber,
    required this.date,
    this.activities = const [],
  });

  ItineraryDay copyWith({
    int? dayNumber,
    DateTime? date,
    List<ItineraryActivity>? activities,
  }) {
    return ItineraryDay(
      dayNumber: dayNumber ?? this.dayNumber,
      date: date ?? this.date,
      activities: activities ?? this.activities,
    );
  }
}

/// An activity within a day's itinerary.
class ItineraryActivity {
  final String id;
  final String title;
  final String time;
  final String location;
  final String notes;
  final bool isCompleted;

  const ItineraryActivity({
    required this.id,
    required this.title,
    required this.time,
    this.location = '',
    this.notes = '',
    this.isCompleted = false,
  });

  ItineraryActivity copyWith({
    String? id,
    String? title,
    String? time,
    String? location,
    String? notes,
    bool? isCompleted,
  }) {
    return ItineraryActivity(
      id: id ?? this.id,
      title: title ?? this.title,
      time: time ?? this.time,
      location: location ?? this.location,
      notes: notes ?? this.notes,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

/// Checklist item for trip preparation.
class ChecklistItem {
  final String id;
  final String title;
  final bool isChecked;

  const ChecklistItem({
    required this.id,
    required this.title,
    this.isChecked = false,
  });

  ChecklistItem copyWith({String? id, String? title, bool? isChecked}) {
    return ChecklistItem(
      id: id ?? this.id,
      title: title ?? this.title,
      isChecked: isChecked ?? this.isChecked,
    );
  }
}
