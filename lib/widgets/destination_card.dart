import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/destination.dart';
import '../features/favorites/providers/favorites_provider.dart';
import '../core/constants/app_constants.dart';

/// Optimized destination card with RepaintBoundary and const sub-widgets.
/// Uses [RepaintBoundary] to isolate repaints from parent rebuilds.
class DestinationCard extends ConsumerWidget {
  final Destination destination;
  final VoidCallback? onTap;
  final bool compact;

  const DestinationCard({
    super.key,
    required this.destination,
    this.onTap,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Only watch the specific favorite state for this destination.
    final isFav = ref.watch(isFavoriteProvider(destination.id));
    final theme = Theme.of(context);

    return RepaintBoundary(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppConstants.radiusLG),
            boxShadow: [
              BoxShadow(
                color: theme.shadowColor.withValues(alpha: 0.08),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppConstants.radiusLG),
            child: Stack(
              children: [
                // Image layer
                _CardImage(
                  imageUrl: destination.primaryImage,
                  heroTag: destination.heroTag,
                  height: compact ? 180 : 240,
                ),

                // Gradient overlay (static, no rebuild)
                const Positioned.fill(child: _GradientOverlay()),

                // Category badge (const children inside)
                Positioned(
                  top: 10,
                  left: 10,
                  child: _CategoryBadge(
                    category: destination.category,
                    icon: destination.categoryIcon,
                  ),
                ),

                // Favorite button – isolated to only rebuild itself
                Positioned(
                  top: 10,
                  right: 10,
                  child: _FavoriteButton(
                    isFav: isFav,
                    onTap: () => ref
                        .read(favoritesProvider.notifier)
                        .toggle(destination.id),
                  ),
                ),

                // Bottom info
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: _CardInfo(
                    name: destination.name,
                    country: destination.country,
                    rating: destination.rating,
                    reviewCount: destination.reviewCount,
                    compact: compact,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────
// Private sub-widgets for performance isolation
// ──────────────────────────────────────────

class _CardImage extends StatelessWidget {
  final String imageUrl;
  final String heroTag;
  final double height;

  const _CardImage({
    required this.imageUrl,
    required this.heroTag,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: heroTag,
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        height: height,
        width: double.infinity,
        fit: BoxFit.cover,
        memCacheWidth: 600,
        placeholder: (_, _) => Container(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          child: const Center(
            child: SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
        ),
        errorWidget: (_, _, _) => Container(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          child: const Icon(Icons.image_outlined, size: 40),
        ),
      ),
    );
  }
}

class _GradientOverlay extends StatelessWidget {
  const _GradientOverlay();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.transparent,
            Colors.black.withValues(alpha: 0.7),
          ],
          stops: const [0.4, 1.0],
        ),
      ),
    );
  }
}

class _CategoryBadge extends StatelessWidget {
  final String category;
  final IconData icon;

  const _CategoryBadge({required this.category, required this.icon});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: theme.colorScheme.onPrimaryContainer),
          const SizedBox(width: 4),
          Text(
            category,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onPrimaryContainer,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _FavoriteButton extends StatelessWidget {
  final bool isFav;
  final VoidCallback onTap;

  const _FavoriteButton({required this.isFav, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.9),
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: Icon(
              isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              key: ValueKey(isFav),
              color: isFav ? Colors.redAccent : Colors.grey[600],
              size: 20,
            ),
          ),
        ),
      ),
    );
  }
}

class _CardInfo extends StatelessWidget {
  final String name;
  final String country;
  final double rating;
  final int reviewCount;
  final bool compact;

  const _CardInfo({
    required this.name,
    required this.country,
    required this.rating,
    required this.reviewCount,
    required this.compact,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            style: theme.textTheme.titleMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.location_on_rounded, size: 14, color: Colors.white70),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  country,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.star_rounded, size: 16, color: Colors.amber),
              const SizedBox(width: 2),
              Text(
                rating.toStringAsFixed(1),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
              if (!compact) ...[
                const SizedBox(width: 4),
                Text(
                  '($reviewCount)',
                  style: const TextStyle(color: Colors.white60, fontSize: 12),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
