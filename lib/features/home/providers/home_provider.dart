import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/destination.dart';
import '../../../services/mock_data.dart';

import '../../admin/providers/admin_provider.dart';

/// Provider for all destinations.
final allDestinationsProvider = Provider<List<Destination>>((ref) {
  return ref.watch(adminProvider).allDestinations;
});

/// Provider for featured destinations.
final featuredDestinationsProvider = Provider<List<Destination>>((ref) {
  return MockData.destinations.where((d) => d.isFeatured).toList();
});

/// Provider for trending destinations.
final trendingDestinationsProvider = Provider<List<Destination>>((ref) {
  return MockData.destinations.where((d) => d.isTrending).toList();
});

/// Selected category filter.
final selectedCategoryProvider = StateProvider<String>((ref) => 'All');

/// Search query.
final searchQueryProvider = StateProvider<String>((ref) => '');

/// Filtered destinations based on category and search.
final filteredDestinationsProvider = Provider<List<Destination>>((ref) {
  final destinations = ref.watch(allDestinationsProvider);
  final category = ref.watch(selectedCategoryProvider);
  final query = ref.watch(searchQueryProvider).toLowerCase();

  var filtered = destinations;

  if (category != 'All') {
    filtered = filtered.where((d) => d.category == category).toList();
  }

  if (query.isNotEmpty) {
    filtered = filtered
        .where((d) =>
            d.name.toLowerCase().contains(query) ||
            d.country.toLowerCase().contains(query) ||
            d.tags.any((t) => t.toLowerCase().contains(query)))
        .toList();
  }

  return filtered;
});

/// Get a single destination by ID.
final destinationByIdProvider =
    Provider.family<Destination?, String>((ref, id) {
  final destinations = ref.watch(allDestinationsProvider);
  try {
    return destinations.firstWhere((d) => d.id == id);
  } catch (_) {
    return null;
  }
});
