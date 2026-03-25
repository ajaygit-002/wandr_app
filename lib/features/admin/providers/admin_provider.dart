import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../services/mock_data.dart';
import '../../home/providers/home_provider.dart';
import '../../../models/destination.dart';

/// Provider for admin-specific state and statistics.
class AdminState {
  final Map<String, dynamic> stats;
  final List<Destination> allDestinations;
  final List<Map<String, dynamic>> activities;
  final bool isLoading;

  AdminState({
    required this.stats,
    required this.allDestinations,
    required this.activities,
    this.isLoading = false,
  });

  AdminState copyWith({
    Map<String, dynamic>? stats,
    List<Destination>? allDestinations,
    List<Map<String, dynamic>>? activities,
    bool? isLoading,
  }) {
    return AdminState(
      stats: stats ?? this.stats,
      allDestinations: allDestinations ?? this.allDestinations,
      activities: activities ?? this.activities,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class AdminNotifier extends StateNotifier<AdminState> {
  AdminNotifier()
      : super(AdminState(
          stats: MockData.appStats,
          allDestinations: MockData.destinations,
          activities: [
            {
              'title': 'New User Registered',
              'subtitle': 'Emma Watson joined Wandr',
              'time': '2m ago',
              'icon': 'person_add_rounded',
            },
            {
              'title': 'New Trip Created',
              'subtitle': 'Winter in Switzerland by Alex',
              'time': '15m ago',
              'icon': 'flight_takeoff_rounded',
            },
            {
              'title': 'Premium Upgrade',
              'subtitle': 'Marco Rossi upgraded to Pro',
              'time': '1h ago',
              'icon': 'payment_rounded',
            },
          ],
        ));

  void addActivity(String title, String subtitle, String icon) {
    final newActivity = {
      'title': title,
      'subtitle': subtitle,
      'time': 'Just now',
      'icon': icon,
    };
    state = state.copyWith(
      activities: [newActivity, ...state.activities.take(9)],
    );
  }

  void addDestination(Destination destination) {
    state = state.copyWith(
      allDestinations: [...state.allDestinations, destination],
    );
    addActivity(
      'New Destination Added',
      '${destination.name} in ${destination.country} is now live',
      'place_rounded',
    );
  }

  void updateDestination(Destination updated) {
    state = state.copyWith(
      allDestinations: state.allDestinations
          .map((d) => d.id == updated.id ? updated : d)
          .toList(),
    );
    addActivity(
      'Destination Updated',
      'Changes to ${updated.name} have been saved',
      'edit_rounded',
    );
  }

  void deleteDestination(String id) {
    final destination = state.allDestinations.firstWhere((d) => d.id == id);
    state = state.copyWith(
      allDestinations: state.allDestinations.where((d) => d.id != id).toList(),
    );
    addActivity(
      'Destination Deleted',
      '${destination.name} was removed by admin',
      'delete_outline_rounded',
    );
  }
  
  // In a real app, this would fetch from a service
  Future<void> refreshStats() async {
    state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(seconds: 1));
    state = state.copyWith(isLoading: false);
  }
}

final adminProvider = StateNotifierProvider<AdminNotifier, AdminState>((ref) {
  return AdminNotifier();
});
