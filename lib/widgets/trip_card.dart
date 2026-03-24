import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/trip.dart';
import '../core/utils/formatters.dart';
import '../core/constants/app_constants.dart';

/// Optimized summary card for a trip with RepaintBoundary and sub-components.
class TripCard extends StatelessWidget {
  final Trip trip;
  final VoidCallback? onTap;
  final double? totalExpense;

  const TripCard({
    super.key,
    required this.trip,
    this.onTap,
    this.totalExpense,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return RepaintBoundary(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppConstants.radiusLG),
            boxShadow: [
              BoxShadow(
                color: theme.shadowColor.withValues(alpha: 0.06),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _TripCoverImage(
                imageUrl: trip.coverImageUrl,
                isOngoing: trip.isOngoing,
                isUpcoming: trip.isUpcoming,
                durationDays: trip.durationDays,
              ),
              _TripInfoSection(
                title: trip.title,
                startDate: trip.startDate,
                endDate: trip.endDate,
                budget: trip.budget,
                totalExpense: totalExpense,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TripCoverImage extends StatelessWidget {
  final String imageUrl;
  final bool isOngoing;
  final bool isUpcoming;
  final int durationDays;

  const _TripCoverImage({
    required this.imageUrl,
    required this.isOngoing,
    required this.isUpcoming,
    required this.durationDays,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Color statusColor;
    String statusText;
    IconData statusIcon;
    if (isOngoing) {
      statusColor = Colors.green;
      statusText = 'Ongoing';
      statusIcon = Icons.flight_takeoff_rounded;
    } else if (isUpcoming) {
      statusColor = theme.colorScheme.primary;
      statusText = 'Upcoming';
      statusIcon = Icons.calendar_month_rounded;
    } else {
      statusColor = Colors.grey;
      statusText = 'Completed';
      statusIcon = Icons.check_circle_rounded;
    }

    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppConstants.radiusLG),
          ),
          child: CachedNetworkImage(
            imageUrl: imageUrl,
            height: 140,
            width: double.infinity,
            fit: BoxFit.cover,
            memCacheHeight: 280, // Optimizing memory for 140px height
            placeholder: (_, _) => Container(
              height: 140,
              color: theme.colorScheme.surfaceContainerHighest,
            ),
            errorWidget: (_, _, _) => Container(
              height: 140,
              color: theme.colorScheme.surfaceContainerHighest,
              child: const Icon(Icons.image_outlined, size: 40),
            ),
          ),
        ),
        // Status badge
        Positioned(
          top: 10,
          left: 10,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.9),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(statusIcon, size: 14, color: Colors.white),
                const SizedBox(width: 4),
                Text(
                  statusText,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
        // Duration badge
        Positioned(
          top: 10,
          right: 10,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.black54,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '$durationDays days',
              style: theme.textTheme.labelSmall?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _TripInfoSection extends StatelessWidget {
  final String title;
  final DateTime startDate;
  final DateTime endDate;
  final double budget;
  final double? totalExpense;

  const _TripInfoSection({
    required this.title,
    required this.startDate,
    required this.endDate,
    required this.budget,
    this.totalExpense,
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
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.calendar_today_rounded,
                  size: 14, color: theme.colorScheme.onSurfaceVariant),
              const SizedBox(width: 4),
              Text(
                Formatters.dateRange(startDate, endDate),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const Spacer(),
              Icon(Icons.account_balance_wallet_rounded,
                  size: 14, color: theme.colorScheme.primary),
              const SizedBox(width: 4),
              Text(
                Formatters.currency(budget),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          if (totalExpense != null) ...[
            const SizedBox(height: 10),
            // Budget progress bar
            _BudgetProgressBar(
              totalExpense: totalExpense!,
              budget: budget,
            ),
            const SizedBox(height: 4),
            Text(
              '${Formatters.currency(totalExpense!)} spent of ${Formatters.currency(budget)}',
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _BudgetProgressBar extends StatelessWidget {
  final double totalExpense;
  final double budget;

  const _BudgetProgressBar({
    required this.totalExpense,
    required this.budget,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = (totalExpense / budget).clamp(0.0, 1.0);
    final isOverBudget = totalExpense > budget;

    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: LinearProgressIndicator(
        value: progress,
        backgroundColor: theme.colorScheme.surfaceContainerHighest,
        valueColor: AlwaysStoppedAnimation(
          isOverBudget ? Colors.redAccent : theme.colorScheme.primary,
        ),
        minHeight: 6,
      ),
    );
  }
}

