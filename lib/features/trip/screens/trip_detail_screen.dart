import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/formatters.dart';
import '../../../widgets/expense_chart.dart';
import '../../../widgets/stat_card.dart';
import '../../../core/utils/responsive.dart';
import '../providers/trip_provider.dart';
import '../providers/expense_provider.dart';

/// Performance-optimized Trip detail screen with isolated rebuilds for tabs.
class TripDetailScreen extends ConsumerWidget {
  final String tripId;

  const TripDetailScreen({super.key, required this.tripId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch only ID and basic info needed for the AppBar/Header
    final trip = ref.watch(tripByIdProvider(tripId));
    final theme = Theme.of(context);

    if (trip == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Trip not found')),
      );
    }

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            _TripDetailAppBar(trip: trip, theme: theme),
          ],
          body: TabBarView(
            children: [
              _TripItineraryTab(tripId: tripId),
              _TripChecklistTab(tripId: tripId),
              _TripExpensesTab(tripId: tripId),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Sub-widgets for isolated rebuilds
// ─────────────────────────────────────────────────────────────────────────────

class _TripDetailAppBar extends StatelessWidget {
  final dynamic trip;
  final ThemeData theme;

  const _TripDetailAppBar({required this.trip, required this.theme});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 200,
      pinned: true,
      leading: Padding(
        padding: const EdgeInsets.all(8),
        child: CircleAvatar(
          backgroundColor: theme.colorScheme.surface.withValues(alpha: 0.8),
          child: IconButton(
            icon: const Icon(Icons.arrow_back_rounded),
            onPressed: () => context.pop(),
          ),
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          trip.title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            shadows: [Shadow(blurRadius: 8, color: Colors.black54)],
          ),
        ),
        background: Stack(
          fit: StackFit.expand,
          children: [
            CachedNetworkImage(
              imageUrl: trip.coverImageUrl,
              fit: BoxFit.cover,
              memCacheHeight: 400,
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.5),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(48),
        child: Container(
          color: theme.colorScheme.surface,
          child: const TabBar(
            labelPadding: EdgeInsets.symmetric(horizontal: 0),
            tabs: [
              Tab(text: 'Itinerary', icon: Icon(Icons.map_rounded, size: 20)),
              Tab(text: 'Checklist', icon: Icon(Icons.checklist_rounded, size: 20)),
              Tab(text: 'Expenses', icon: Icon(Icons.receipt_long_rounded, size: 20)),
            ],
          ),
        ),
      ),
    );
  }
}

class _TripItineraryTab extends ConsumerWidget {
  final String tripId;
  const _TripItineraryTab({required this.tripId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itinerary = ref.watch(tripByIdProvider(tripId).select((t) => t?.itinerary ?? []));
    final theme = Theme.of(context);

    if (itinerary.isEmpty) {
      return const _EmptyTabState(
        icon: Icons.calendar_today_rounded,
        message: 'No itinerary yet',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: itinerary.length,
      itemBuilder: (context, dayIndex) {
        final day = itinerary[dayIndex];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _DayHeader(dayNumber: day.dayNumber, date: day.date, theme: theme),
            ...day.activities.map(
              (activity) => _ActivityItem(
                tripId: tripId,
                dayIndex: dayIndex,
                activity: activity,
                theme: theme,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _DayHeader extends StatelessWidget {
  final int dayNumber;
  final DateTime date;
  final ThemeData theme;

  const _DayHeader({required this.dayNumber, required this.date, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Day $dayNumber',
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            Formatters.date(date),
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivityItem extends ConsumerWidget {
  final String tripId;
  final int dayIndex;
  final dynamic activity;
  final ThemeData theme;

  const _ActivityItem({
    required this.tripId,
    required this.dayIndex,
    required this.activity,
    required this.theme,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _TimelineLine(isCompleted: activity.isCompleted, theme: theme),
          const SizedBox(width: 12),
          Expanded(
            child: InkWell(
              onTap: () {
                ref.read(tripProvider.notifier).toggleActivity(tripId, dayIndex, activity.id);
              },
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            activity.title,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              decoration: activity.isCompleted ? TextDecoration.lineThrough : null,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Row(
                            children: [
                              Icon(Icons.access_time_rounded, size: 12, color: theme.colorScheme.onSurfaceVariant),
                              const SizedBox(width: 4),
                              Text(activity.time, style: theme.textTheme.labelSmall),
                            ],
                          ),
                        ],
                      ),
                    ),
                    if (activity.isCompleted)
                      const Icon(Icons.check_circle_rounded, color: Colors.green, size: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TimelineLine extends StatelessWidget {
  final bool isCompleted;
  final ThemeData theme;

  const _TimelineLine({required this.isCompleted, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isCompleted ? Colors.green : theme.colorScheme.primary,
            border: Border.all(color: theme.colorScheme.surface, width: 2),
          ),
        ),
        Container(
          width: 2,
          height: 50,
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.4),
        ),
      ],
    );
  }
}

class _TripChecklistTab extends ConsumerWidget {
  final String tripId;
  const _TripChecklistTab({required this.tripId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final checklist = ref.watch(tripByIdProvider(tripId).select((t) => t?.checklist ?? []));
    final theme = Theme.of(context);
    final checkedCount = checklist.where((c) => c.isChecked).length;

    return Column(
      children: [
        _ChecklistProgress(checkedCount: checkedCount, totalCount: checklist.length, theme: theme),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: checklist.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final item = checklist[index];
              return _ChecklistItem(tripId: tripId, item: item, theme: theme);
            },
          ),
        ),
        _AddChecklistItemButton(tripId: tripId),
      ],
    );
  }
}

class _ChecklistProgress extends StatelessWidget {
  final int checkedCount;
  final int totalCount;
  final ThemeData theme;

  const _ChecklistProgress({required this.checkedCount, required this.totalCount, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: totalCount == 0 ? 0 : checkedCount / totalCount,
                minHeight: 8,
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            '$checkedCount / $totalCount',
            style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _ChecklistItem extends ConsumerWidget {
  final String tripId;
  final dynamic item;
  final ThemeData theme;

  const _ChecklistItem({required this.tripId, required this.item, required this.theme});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListTile(
      leading: Checkbox(
        value: item.isChecked,
        onChanged: (_) => ref.read(tripProvider.notifier).toggleChecklistItem(tripId, item.id),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      title: Text(
        item.title,
        style: TextStyle(
          decoration: item.isChecked ? TextDecoration.lineThrough : null,
          color: item.isChecked ? theme.colorScheme.onSurfaceVariant : null,
        ),
      ),
      contentPadding: EdgeInsets.zero,
    );
  }
}

class _AddChecklistItemButton extends ConsumerWidget {
  final String tripId;
  const _AddChecklistItemButton({required this.tripId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: OutlinedButton.icon(
        onPressed: () => _showAddChecklistDialog(context, ref),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Item'),
        style: OutlinedButton.styleFrom(minimumSize: const Size(double.infinity, 48)),
      ),
    );
  }

  void _showAddChecklistDialog(BuildContext context, WidgetRef ref) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Checklist Item'),
        content: TextField(controller: controller, autofocus: true, decoration: const InputDecoration(hintText: 'Item title')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                ref.read(tripProvider.notifier).addChecklistItem(tripId, controller.text.trim());
                Navigator.pop(context);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}

class _TripExpensesTab extends ConsumerWidget {
  final String tripId;
  const _TripExpensesTab({required this.tripId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expenses = ref.watch(expensesByTripProvider(tripId));
    final totalExpense = ref.watch(tripTotalExpenseProvider(tripId));
    final budget = ref.watch(tripByIdProvider(tripId).select((t) => t?.budget ?? 0.0));
    final theme = Theme.of(context);
    final categoryBreakdown = ref.read(expenseProvider.notifier).getCategoryBreakdown(tripId);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _BudgetStats(budget: budget, totalSpent: totalExpense, theme: theme),
          const SizedBox(height: 24),
          ExpenseChart(categoryBreakdown: categoryBreakdown, totalBudget: budget, totalSpent: totalExpense),
          const SizedBox(height: 24),
          _RecentExpensesHeader(tripId: tripId, theme: theme),
          const SizedBox(height: 8),
          ...expenses.map((e) => _ExpenseItem(expense: e, theme: theme)),
        ],
      ),
    );
  }
}

class _BudgetStats extends StatelessWidget {
  final double budget;
  final double totalSpent;
  final ThemeData theme;

  const _BudgetStats({required this.budget, required this.totalSpent, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: StatCard(label: 'Budget', value: Formatters.currency(budget), icon: Icons.account_balance_wallet_rounded, iconColor: theme.colorScheme.primary)),
            const SizedBox(width: 12),
            Expanded(child: StatCard(label: 'Spent', value: Formatters.currency(totalSpent), icon: Icons.payments_rounded, iconColor: totalSpent > budget ? Colors.redAccent : Colors.green)),
          ],
        ),
        const SizedBox(height: 12),
        StatCard(
          label: 'Remaining Budget',
          value: Formatters.currency((budget - totalSpent).clamp(0.0, double.infinity)),
          icon: Icons.savings_rounded,
          iconColor: Colors.amber,
        ),
      ],
    );
  }
}

class _RecentExpensesHeader extends ConsumerWidget {
  final String tripId;
  final ThemeData theme;
  const _RecentExpensesHeader({required this.tripId, required this.theme});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Recent Expenses', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
        TextButton.icon(
          onPressed: () => _showAddExpenseDialog(context, ref),
          icon: const Icon(Icons.add_rounded, size: 18),
          label: const Text('Add'),
        ),
      ],
    );
  }

  void _showAddExpenseDialog(BuildContext context, WidgetRef ref) {
    final titleController = TextEditingController();
    final amountController = TextEditingController();
    String selectedCategory = 'Food';

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Add Expense'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: titleController, decoration: const InputDecoration(labelText: 'Title')),
              const SizedBox(height: 12),
              TextField(controller: amountController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Amount', prefixText: '\$ ')),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: selectedCategory,
                decoration: const InputDecoration(labelText: 'Category'),
                items: AppConstants.expenseCategories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                onChanged: (v) => setState(() => selectedCategory = v ?? 'Food'),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            FilledButton(
              onPressed: () {
                final amount = double.tryParse(amountController.text) ?? 0;
                if (titleController.text.isNotEmpty && amount > 0) {
                  ref.read(expenseProvider.notifier).addExpense(tripId: tripId, title: titleController.text.trim(), amount: amount, category: selectedCategory);
                  Navigator.pop(context);
                }
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExpenseItem extends StatelessWidget {
  final dynamic expense;
  final ThemeData theme;

  const _ExpenseItem({required this.expense, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: theme.colorScheme.surfaceContainerLow, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: theme.colorScheme.primaryContainer, borderRadius: BorderRadius.circular(10)),
            child: Icon(_expenseIcon(expense.category), size: 20, color: theme.colorScheme.onPrimaryContainer),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(expense.title, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                Text(expense.category, style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
              ],
            ),
          ),
          Text(Formatters.currency(expense.amount), style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  IconData _expenseIcon(String category) {
    switch (category) {
      case 'Food': return Icons.restaurant_rounded;
      case 'Transport': return Icons.directions_car_rounded;
      case 'Hotel': return Icons.hotel_rounded;
      case 'Activities': return Icons.local_activity_rounded;
      case 'Shopping': return Icons.shopping_bag_rounded;
      default: return Icons.receipt_rounded;
    }
  }
}

class _EmptyTabState extends StatelessWidget {
  final IconData icon;
  final String message;

  const _EmptyTabState({required this.icon, required this.message});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 48, color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.5)),
          const SizedBox(height: 12),
          Text(message, style: theme.textTheme.titleSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
        ],
      ),
    );
  }
}
