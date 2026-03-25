import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/responsive.dart';
import '../../../widgets/stat_card.dart';
import '../providers/admin_provider.dart';

/// High-end admin dashboard with KPIs and analytics.
class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final adminState = ref.watch(adminProvider);
    final stats = adminState.stats;
    final hPad = Responsive.horizontalPadding(context);

    // Filtered indigo-based theme for admin side
    final adminColorScheme = ColorScheme.fromSeed(
      seedColor: Colors.indigo,
      brightness: theme.brightness,
    );

    return Theme(
      data: theme.copyWith(colorScheme: adminColorScheme),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_rounded),
            onPressed: () => context.go('/home'),
          ),
          title: const Text('Admin Console', style: TextStyle(fontWeight: FontWeight.bold)),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh_rounded),
              onPressed: () => ref.read(adminProvider.notifier).refreshStats(),
            ),
            IconButton(
              icon: const Icon(Icons.notifications_none_rounded),
              onPressed: () {},
            ),
          ],
        ),
        body: adminState.isLoading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildWelcomeHeader(theme, stats),
                    const SizedBox(height: 24),
                    _buildKPISection(context, stats, adminColorScheme),
                    const SizedBox(height: 32),
                    _buildChartSection(theme, stats, adminColorScheme),
                    const SizedBox(height: 32),
                    _buildRecentActivity(theme, adminState.activities),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildWelcomeHeader(ThemeData theme, Map<String, dynamic> stats) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Overview',
          style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        Text(
          'Status for the last 30 days • +${stats['monthlyGrowth']}% growth',
          style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }

  Widget _buildKPISection(BuildContext context, Map<String, dynamic> stats, ColorScheme scheme) {
    final isMobile = Responsive.isMobile(context);
    
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: isMobile ? 2 : 4,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.2,
      children: [
        StatCard(
          label: 'Total Users',
          value: stats['totalUsers'].toString(),
          icon: Icons.people_alt_rounded,
          iconColor: Colors.blue,
        ),
        StatCard(
          label: 'Total Revenue',
          value: Formatters.currency(stats['totalRevenue']),
          icon: Icons.monetization_on_rounded,
          iconColor: Colors.green,
        ),
        StatCard(
          label: 'Active Trips',
          value: stats['activeTrips'].toString(),
          icon: Icons.map_rounded,
          iconColor: Colors.orange,
        ),
        StatCard(
          label: 'Destinations',
          value: stats['totalDestinations'].toString(),
          icon: Icons.place_rounded,
          iconColor: scheme.primary,
        ),
      ],
    );
  }

  Widget _buildChartSection(ThemeData theme, Map<String, dynamic> stats, ColorScheme scheme) {
    final List<dynamic> data = stats['revenueData'];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppConstants.radiusLG),
        border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Revenue Trend', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              DropdownButton<String>(
                value: 'Monthly',
                underline: const SizedBox(),
                style: theme.textTheme.labelMedium?.copyWith(color: scheme.primary),
                items: ['Weekly', 'Monthly', 'Yearly'].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                onChanged: (_) {},
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 220,
            child: LineChart(
              LineChartData(
                gridData: const FlGridData(show: false),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        int index = value.toInt();
                        if (index >= 0 && index < data.length) {
                          return Text(data[index]['month'], style: theme.textTheme.labelSmall);
                        }
                        return const SizedBox();
                      },
                    ),
                  ),
                  leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: data.asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value['value'] / 1000)).toList(),
                    isCurved: true,
                    color: scheme.primary,
                    barWidth: 3,
                    dotData: const FlDotData(show: false),
                    belowBarData: BarAreaData(
                      show: true,
                      color: scheme.primary.withValues(alpha: 0.1),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentActivity(ThemeData theme, List<Map<String, dynamic>> activities) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent Activity',
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        if (activities.isEmpty)
          const Center(child: Text('No recent activity'))
        else
          ...activities.map((activity) => _ActivityTile(
                icon: _getIconData(activity['icon'] as String),
                title: activity['title'] as String,
                subtitle: activity['subtitle'] as String,
                time: activity['time'] as String,
                theme: theme,
              )),
      ],
    );
  }

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'person_add_rounded':
        return Icons.person_add_rounded;
      case 'flight_takeoff_rounded':
        return Icons.flight_takeoff_rounded;
      case 'payment_rounded':
        return Icons.payment_rounded;
      case 'place_rounded':
        return Icons.place_rounded;
      case 'edit_rounded':
        return Icons.edit_rounded;
      case 'delete_outline_rounded':
        return Icons.delete_outline_rounded;
      default:
        return Icons.info_outline_rounded;
    }
  }
}

class _ActivityTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String time;
  final ThemeData theme;

  const _ActivityTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 18, color: theme.colorScheme.onPrimaryContainer),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                Text(subtitle, style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
              ],
            ),
          ),
          Text(time, style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
        ],
      ),
    );
  }
}
