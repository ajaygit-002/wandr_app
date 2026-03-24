import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../core/utils/responsive.dart';

/// Responsive pie chart widget showing expense category breakdown.
class ExpenseChart extends StatelessWidget {
  final Map<String, double> categoryBreakdown;
  final double totalBudget;
  final double totalSpent;

  const ExpenseChart({
    super.key,
    required this.categoryBreakdown,
    required this.totalBudget,
    required this.totalSpent,
  });

  static const _categoryColors = {
    'Food': Color(0xFFFF6B6B),
    'Transport': Color(0xFF4ECDC4),
    'Hotel': Color(0xFF45B7D1),
    'Activities': Color(0xFFFFA726),
    'Shopping': Color(0xFFAB47BC),
    'Other': Color(0xFF78909C),
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isTablet = Responsive.isTablet(context);
    final chartSize = isTablet ? 260.0 : 200.0;

    if (categoryBreakdown.isEmpty) {
      return SizedBox(
        height: 200,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.pie_chart_outline_rounded,
                  size: 48, color: theme.colorScheme.onSurfaceVariant),
              const SizedBox(height: 8),
              Text(
                'No expenses yet',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      );
    }

    final sections = categoryBreakdown.entries.map((entry) {
      final color = _categoryColors[entry.key] ?? Colors.grey;
      final percentage = (entry.value / totalSpent * 100);

      return PieChartSectionData(
        color: color,
        value: entry.value,
        title: '${percentage.toStringAsFixed(0)}%',
        radius: isTablet ? 70 : 55,
        titleStyle: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    }).toList();

    return Column(
      children: [
        RepaintBoundary(
          child: SizedBox(
            height: chartSize,
            child: PieChart(
              PieChartData(
                sections: sections,
                centerSpaceRadius: isTablet ? 55 : 42,
                sectionsSpace: 2,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Legend
        Wrap(
          spacing: 16,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: categoryBreakdown.entries.map((entry) {
            final color = _categoryColors[entry.key] ?? Colors.grey;
            return _LegendItem(color: color, label: entry.key, theme: theme);
          }).toList(),
        ),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;
  final ThemeData theme;

  const _LegendItem({required this.color, required this.label, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

