import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../widgets/destination_card.dart';
import '../providers/favorites_provider.dart';
import '../../../features/home/providers/home_provider.dart';
import '../../../core/utils/responsive.dart';

/// Performance-optimized Favorites screen with responsive grid.
class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final favoriteIds = ref.watch(favoritesProvider);
    final allDestinations = ref.watch(allDestinationsProvider);
    final hPad = Responsive.horizontalPadding(context);
    
    // Memoized selection logic
    final favorites = allDestinations
        .where((d) => favoriteIds.contains(d.id))
        .toList();

    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            floating: true,
            snap: true,
            title: Text(
              'Favorites',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            actions: [
              if (favorites.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Center(
                    child: Badge(
                      label: Text('${favorites.length}'),
                      backgroundColor: theme.colorScheme.primary,
                    ),
                  ),
                ),
            ],
          ),
          if (favorites.isEmpty)
            const SliverFillRemaining(child: _EmptyFavoritesState())
          else
            SliverPadding(
              padding: EdgeInsets.fromLTRB(hPad, 8, hPad, 100),
              sliver: SliverGrid(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: Responsive.isMobile(context) ? 2 : (Responsive.isTablet(context) ? 3 : 4),
                  childAspectRatio: 0.85,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final destination = favorites[index];
                    return DestinationCard(
                      key: ValueKey(destination.id),
                      destination: destination,
                      compact: true,
                      onTap: () => context.push('/destination/${destination.id}'),
                    );
                  },
                  childCount: favorites.length,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _EmptyFavoritesState extends StatelessWidget {
  const _EmptyFavoritesState();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.favorite_border_rounded,
              size: 64,
              color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.5)),
          const SizedBox(height: 16),
          Text(
            'No favorites yet',
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Tap the heart icon to save destinations',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

