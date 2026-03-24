import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../services/mock_data.dart';
import '../../home/providers/home_provider.dart';
import '../../../models/destination.dart';

/// Provider for admin-specific state and statistics.
class AdminState {
  final Map<String, dynamic> stats;
  final List<Destination> allDestinations;
  final bool isLoading;

  AdminState({
    required this.stats,
    required this.allDestinations,
    this.isLoading = false,
  });

  AdminState copyWith({
    Map<String, dynamic>? stats,
    List<Destination>? allDestinations,
    bool? isLoading,
  }) {
    return AdminState(
      stats: stats ?? this.stats,
      allDestinations: allDestinations ?? this.allDestinations,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class AdminNotifier extends StateNotifier<AdminState> {
  AdminNotifier()
      : super(AdminState(
          stats: MockData.appStats,
          allDestinations: MockData.destinations,
        ));

  void updateDestination(Destination updated) {
    state = state.copyWith(
      allDestinations: state.allDestinations
          .map((d) => d.id == updated.id ? updated : d)
          .toList(),
    );
  }

  void deleteDestination(String id) {
    state = state.copyWith(
      allDestinations: state.allDestinations.where((d) => d.id != id).toList(),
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
