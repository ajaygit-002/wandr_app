import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../widgets/trip_card.dart';
import '../providers/trip_provider.dart';
import '../providers/expense_provider.dart';
import '../../../core/utils/responsive.dart';

/// Responsive trips list screen with performance optimizations.
class TripsScreen extends ConsumerWidget {
  const TripsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Only watch trips IDs to avoid rebuilding the list on trip data changes
    // (Actual Trip data is handled within TripListItem)
    final tripIds = ref.watch(tripProvider.select((trips) => trips.map((t) => t.id).toList()));
    final theme = Theme.of(context);
    final hPad = Responsive.horizontalPadding(context);
    final isMobile = Responsive.isMobile(context);

    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            floating: true,
            snap: true,
            title: Text(
              'My Trips',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.sort_rounded),
                onPressed: () {},
              ),
            ],
          ),
          if (tripIds.isEmpty)
            const SliverFillRemaining(child: _EmptyTripsState())
          else if (isMobile)
            SliverPadding(
              padding: EdgeInsets.fromLTRB(hPad, 8, hPad, 100),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => _TripListItem(tripId: tripIds[index]),
                  childCount: tripIds.length,
                ),
              ),
            )
          else
            SliverPadding(
              padding: EdgeInsets.fromLTRB(hPad, 16, hPad, 100),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.4,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 4,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) => _TripListItem(tripId: tripIds[index]),
                  childCount: tripIds.length,
                ),
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/create-trip'),
        icon: const Icon(Icons.add_rounded),
        label: const Text('New Trip'),
      ),
    );
  }
}

class _TripListItem extends ConsumerWidget {
  final String tripId;
  const _TripListItem({required this.tripId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Isolated rebuild for this specific trip
    final trip = ref.watch(tripProvider.select((trips) => trips.firstWhere((t) => t.id == tripId)));
    final totalExpense = ref.watch(tripTotalExpenseProvider(tripId));
    
    return TripCard(
      key: ValueKey(tripId),
      trip: trip,
      totalExpense: totalExpense,
      onTap: () => context.push('/trip/$tripId'),
    );
  }
}

class _EmptyTripsState extends StatelessWidget {
  const _EmptyTripsState();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.flight_takeoff_rounded,
              size: 64,
              color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.5)),
          const SizedBox(height: 16),
          Text(
            'No trips planned yet',
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Tap + to start planning your next adventure',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

