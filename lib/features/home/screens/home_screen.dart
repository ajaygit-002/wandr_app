import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/responsive.dart';
import '../../../widgets/destination_card.dart';
import '../../../widgets/search_bar_widget.dart';
import '../../../widgets/category_chip.dart';
import '../providers/home_provider.dart';
import '../../../features/auth/providers/auth_provider.dart';

/// Home screen — fully responsive, performance-optimised with minimal rebuilds.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Select only what we need from auth to avoid rebuilding on unrelated changes
    final userName = ref.watch(
      authProvider.select((s) => s.user?.name.split(' ').first ?? 'Traveler'),
    );
    final userAvatar =
        ref.watch(authProvider.select((s) => s.user?.avatarUrl ?? ''));

    final hPad = Responsive.horizontalPadding(context);

    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _HomeAppBar(userName: userName, avatarUrl: userAvatar),

          _SearchSection(hPad: hPad, ref: ref),

          _SectionHeader(title: 'Featured', hPad: hPad),
          _FeaturedCarousel(hPad: hPad),

          _SectionHeader(title: 'Categories', hPad: hPad),
          _CategoryRow(hPad: hPad),

          _SectionHeader(title: 'Trending Now 🔥', hPad: hPad),
          _TrendingCarousel(hPad: hPad),

          _SectionHeader(title: 'Explore All', hPad: hPad),

          _DestinationsGrid(hPad: hPad),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Sub-widgets (each is a ConsumerWidget/StatelessWidget watching minimal state)
// ─────────────────────────────────────────────────────────────────────────────

class _HomeAppBar extends StatelessWidget {
  final String userName;
  final String avatarUrl;

  const _HomeAppBar({required this.userName, required this.avatarUrl});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SliverAppBar(
      expandedHeight: 0,
      floating: true,
      snap: true,
      title: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundImage:
                avatarUrl.isNotEmpty ? CachedNetworkImageProvider(avatarUrl) : null,
            child: avatarUrl.isEmpty
                ? const Icon(Icons.person_rounded, size: 20)
                : null,
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello, $userName 👋',
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              Text(
                'Where to next?',
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              ),
            ],
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: Badge(
            smallSize: 8,
            child: Icon(Icons.notifications_outlined,
                color: theme.colorScheme.onSurface),
          ),
          onPressed: () {},
        ),
        const SizedBox(width: 8),
      ],
    );
  }
}

class _SearchSection extends ConsumerWidget {
  final double hPad;
  final WidgetRef ref;
  const _SearchSection({required this.hPad, required this.ref});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.fromLTRB(hPad, 8, hPad, 16),
        child: SearchBarWidget(
          onChanged: (q) => ref.read(searchQueryProvider.notifier).state = q,
          onFilterTap: () => _FilterSheet.show(context),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final double hPad;

  const _SectionHeader({required this.title, required this.hPad});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.fromLTRB(hPad, 24, hPad, 8),
        child: Text(
          title,
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class _FeaturedCarousel extends ConsumerWidget {
  final double hPad;
  const _FeaturedCarousel({required this.hPad});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final featured = ref.watch(featuredDestinationsProvider);
    final cardHeight = Responsive.featuredCardHeight(context);
    final cardWidth = Responsive.featuredCardWidth(context);

    return SliverToBoxAdapter(
      child: SizedBox(
        height: cardHeight,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: hPad),
          itemCount: featured.length,
          separatorBuilder: (_, _) => const SizedBox(width: 14),
          itemBuilder: (context, index) {
            final dest = featured[index];
            return SizedBox(
              width: cardWidth,
              child: DestinationCard(
                key: ValueKey(dest.id),
                destination: dest,
                compact: true,
                onTap: () => context.push('/destination/${dest.id}'),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _CategoryRow extends ConsumerWidget {
  final double hPad;
  const _CategoryRow({required this.hPad});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Only watch the selected category — not filters or search state
    final selectedCategory = ref.watch(selectedCategoryProvider);

    return SliverToBoxAdapter(
      child: SizedBox(
        height: 48,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: hPad),
          itemCount: AppConstants.categories.length,
          separatorBuilder: (_, _) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            final cat = AppConstants.categories[index];
            return CategoryChip(
              key: ValueKey(cat),
              label: cat,
              icon: CategoryChip.iconFor(cat),
              isSelected: selectedCategory == cat,
              onTap: () =>
                  ref.read(selectedCategoryProvider.notifier).state = cat,
            );
          },
        ),
      ),
    );
  }
}

class _TrendingCarousel extends ConsumerWidget {
  final double hPad;
  const _TrendingCarousel({required this.hPad});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trending = ref.watch(trendingDestinationsProvider);
    final cardWidth = Responsive.trendingCardWidth(context);

    return SliverToBoxAdapter(
      child: SizedBox(
        height: 200,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: hPad),
          itemCount: trending.length,
          separatorBuilder: (_, _) => const SizedBox(width: 14),
          itemBuilder: (context, index) {
            final dest = trending[index];
            return SizedBox(
              width: cardWidth,
              child: DestinationCard(
                key: ValueKey(dest.id),
                destination: dest,
                compact: true,
                onTap: () => context.push('/destination/${dest.id}'),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _DestinationsGrid extends ConsumerWidget {
  final double hPad;
  const _DestinationsGrid({required this.hPad});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final destinations = ref.watch(filteredDestinationsProvider);
    final columns = Responsive.destinationColumns(context);

    if (columns == 1) {
      // Single column list on mobile
      return SliverPadding(
        padding: EdgeInsets.fromLTRB(hPad, 0, hPad, 100),
        sliver: SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              final dest = destinations[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: DestinationCard(
                  key: ValueKey(dest.id),
                  destination: dest,
                  onTap: () => context.push('/destination/${dest.id}'),
                ),
              );
            },
            childCount: destinations.length,
          ),
        ),
      );
    }

    // Multi-column grid for tablet/desktop
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(hPad, 0, hPad, 100),
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: columns,
          childAspectRatio: 0.82,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final dest = destinations[index];
            return DestinationCard(
              key: ValueKey(dest.id),
              destination: dest,
              compact: true,
              onTap: () => context.push('/destination/${dest.id}'),
            );
          },
          childCount: destinations.length,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Filter bottom sheet (extracted to avoid inline build clutter)
// ─────────────────────────────────────────────────────────────────────────────

class _FilterSheet extends StatelessWidget {
  const _FilterSheet();

  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => const _FilterSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DraggableScrollableSheet(
      initialChildSize: 0.5,
      minChildSize: 0.3,
      maxChildSize: 0.7,
      expand: false,
      builder: (context, _) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.outlineVariant,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Filter Destinations',
                style: theme.textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              Text('Price Range', style: theme.textTheme.titleSmall),
              const SizedBox(height: 8),
              RangeSlider(
                values: const RangeValues(50, 300),
                min: 0,
                max: 500,
                divisions: 10,
                labels: const RangeLabels('\$50', '\$300'),
                onChanged: (_) {},
              ),
              const SizedBox(height: 16),
              Text('Minimum Rating', style: theme.textTheme.titleSmall),
              const SizedBox(height: 8),
              Row(
                children: List.generate(
                  5,
                  (i) => Icon(
                    Icons.star_rounded,
                    color: i < 4 ? Colors.amber : Colors.grey[300],
                    size: 32,
                  ),
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Apply Filters'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
