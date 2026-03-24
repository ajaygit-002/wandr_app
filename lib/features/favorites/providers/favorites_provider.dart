import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Favorites state - stores destination IDs.
final favoritesProvider =
    StateNotifierProvider<FavoritesNotifier, Set<String>>((ref) {
  return FavoritesNotifier();
});

class FavoritesNotifier extends StateNotifier<Set<String>> {
  FavoritesNotifier() : super({'dest_1', 'dest_5'}); // Pre-populate some favorites

  void toggle(String destinationId) {
    if (state.contains(destinationId)) {
      state = {...state}..remove(destinationId);
    } else {
      state = {...state, destinationId};
    }
  }

  bool isFavorite(String destinationId) => state.contains(destinationId);
}

/// Check if a specific destination is favorited.
final isFavoriteProvider = Provider.family<bool, String>((ref, id) {
  return ref.watch(favoritesProvider).contains(id);
});
