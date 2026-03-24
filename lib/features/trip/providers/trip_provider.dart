import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/trip.dart';
import '../../../services/mock_data.dart';
import 'package:uuid/uuid.dart';

class TripNotifier extends StateNotifier<List<Trip>> {
  TripNotifier() : super(MockData.trips);

  final _uuid = const Uuid();

  /// Create a new trip.
  void createTrip({
    required String title,
    required DateTime startDate,
    required DateTime endDate,
    required double budget,
    String coverImageUrl = '',
  }) {
    final trip = Trip(
      id: 'trip_${_uuid.v4().substring(0, 8)}',
      title: title,
      coverImageUrl: coverImageUrl.isNotEmpty
          ? coverImageUrl
          : 'https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?w=800',
      startDate: startDate,
      endDate: endDate,
      budget: budget,
      checklist: const [
        ChecklistItem(id: 'chk_new_1', title: 'Book flights'),
        ChecklistItem(id: 'chk_new_2', title: 'Reserve accommodation'),
        ChecklistItem(id: 'chk_new_3', title: 'Travel insurance'),
        ChecklistItem(id: 'chk_new_4', title: 'Pack essentials'),
      ],
    );
    state = [...state, trip];
  }

  /// Delete a trip.
  void deleteTrip(String tripId) {
    state = state.where((t) => t.id != tripId).toList();
  }

  /// Update a trip.
  void updateTrip(Trip updatedTrip) {
    state = state.map((t) => t.id == updatedTrip.id ? updatedTrip : t).toList();
  }

  /// Toggle a checklist item.
  void toggleChecklistItem(String tripId, String itemId) {
    state = state.map((trip) {
      if (trip.id != tripId) return trip;
      final updatedChecklist = trip.checklist.map((item) {
        if (item.id != itemId) return item;
        return item.copyWith(isChecked: !item.isChecked);
      }).toList();
      return trip.copyWith(checklist: updatedChecklist);
    }).toList();
  }

  /// Toggle an activity's completion status.
  void toggleActivity(String tripId, int dayIndex, String activityId) {
    state = state.map((trip) {
      if (trip.id != tripId) return trip;
      final updatedItinerary = List<ItineraryDay>.from(trip.itinerary);
      if (dayIndex < updatedItinerary.length) {
        final day = updatedItinerary[dayIndex];
        final updatedActivities = day.activities.map((act) {
          if (act.id != activityId) return act;
          return act.copyWith(isCompleted: !act.isCompleted);
        }).toList();
        updatedItinerary[dayIndex] = day.copyWith(activities: updatedActivities);
      }
      return trip.copyWith(itinerary: updatedItinerary);
    }).toList();
  }

  /// Add a destination ID to a trip.
  void addDestinationToTrip(String tripId, String destinationId) {
    state = state.map((trip) {
      if (trip.id != tripId) return trip;
      if (trip.destinationIds.contains(destinationId)) return trip;
      return trip.copyWith(
        destinationIds: [...trip.destinationIds, destinationId],
      );
    }).toList();
  }

  /// Add a checklist item to a trip.
  void addChecklistItem(String tripId, String title) {
    state = state.map((trip) {
      if (trip.id != tripId) return trip;
      return trip.copyWith(
        checklist: [
          ...trip.checklist,
          ChecklistItem(
            id: 'chk_${_uuid.v4().substring(0, 8)}',
            title: title,
          ),
        ],
      );
    }).toList();
  }
}

final tripProvider = StateNotifierProvider<TripNotifier, List<Trip>>((ref) {
  return TripNotifier();
});

/// Get a single trip by ID.
final tripByIdProvider = Provider.family<Trip?, String>((ref, id) {
  final trips = ref.watch(tripProvider);
  try {
    return trips.firstWhere((t) => t.id == id);
  } catch (_) {
    return null;
  }
});
