import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/responsive.dart';
import '../../../widgets/stat_card.dart';
import '../../auth/providers/auth_provider.dart';
import '../providers/theme_provider.dart';

/// Profile and settings screen with responsive optimizations.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final user = ref.watch(authProvider).user;
    final themeMode = ref.watch(themeModeProvider);
    final hPad = Responsive.horizontalPadding(context);

    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            expandedHeight: 0,
            floating: true,
            title: Text(
              'Profile',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: hPad, vertical: AppConstants.paddingLG),
              child: Column(
                children: [
                  // Avatar and info
                  RepaintBoundary(
                    child: CircleAvatar(
                      radius: 48,
                      backgroundImage: user?.avatarUrl.isNotEmpty == true
                          ? CachedNetworkImageProvider(user!.avatarUrl)
                          : null,
                      child: user?.avatarUrl.isEmpty != false
                          ? const Icon(Icons.person_rounded, size: 48)
                          : null,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    user?.name ?? 'Traveler',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    user?.email ?? '',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Stats
                  Row(
                    children: [
                      Expanded(
                        child: StatCard(
                          label: 'Trips',
                          value: '${user?.tripsCount ?? 0}',
                          icon: Icons.flight_rounded,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: StatCard(
                          label: 'Countries',
                          value: '${user?.countriesVisited ?? 0}',
                          icon: Icons.public_rounded,
                          iconColor: Colors.green,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: StatCard(
                          label: 'Reviews',
                          value: '24',
                          icon: Icons.rate_review_rounded,
                          iconColor: Colors.amber,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // Settings section
                  _buildSectionHeader(theme, 'Settings'),
                  const SizedBox(height: 8),

                  // Theme toggle
                  _buildSettingsTile(
                    theme: theme,
                    icon: themeMode == ThemeMode.dark
                        ? Icons.dark_mode_rounded
                        : Icons.light_mode_rounded,
                    title: 'Dark Mode',
                    trailing: Switch.adaptive(
                      value: themeMode == ThemeMode.dark,
                      onChanged: (_) =>
                          ref.read(themeModeProvider.notifier).toggle(),
                    ),
                  ),

                  _buildSettingsTile(
                    theme: theme,
                    icon: Icons.language_rounded,
                    title: 'Language',
                    subtitle: 'English',
                    onTap: () {},
                  ),

                  _buildSettingsTile(
                    theme: theme,
                    icon: Icons.notifications_outlined,
                    title: 'Notifications',
                    onTap: () {},
                  ),

                  _buildSettingsTile(
                    theme: theme,
                    icon: Icons.cloud_download_outlined,
                    title: 'Offline Mode',
                    subtitle: 'Download destinations for offline access',
                    onTap: () {},
                  ),

                  // Admin entry point
                  if (user?.isAdmin ?? false) ...[
                    const SizedBox(height: 24),
                    _buildSectionHeader(theme, 'Administration'),
                    const SizedBox(height: 8),
                    _buildSettingsTile(
                      theme: theme,
                      icon: Icons.admin_panel_settings_rounded,
                      title: 'Admin Console',
                      subtitle: 'Manage app data and view analytics',
                      onTap: () => GoRouter.of(context).push('/admin'),
                    ),
                  ],

                  const SizedBox(height: 24),
                  _buildSectionHeader(theme, 'Account'),
                  const SizedBox(height: 8),

                  _buildSettingsTile(
                    theme: theme,
                    icon: Icons.person_outline_rounded,
                    title: 'Edit Profile',
                    onTap: () {},
                  ),

                  _buildSettingsTile(
                    theme: theme,
                    icon: Icons.security_outlined,
                    title: 'Privacy & Security',
                    onTap: () {},
                  ),

                  _buildSettingsTile(
                    theme: theme,
                    icon: Icons.help_outline_rounded,
                    title: 'Help & Support',
                    onTap: () {},
                  ),

                  _buildSettingsTile(
                    theme: theme,
                    icon: Icons.info_outline_rounded,
                    title: 'About',
                    subtitle: 'Version 1.0.0',
                    onTap: () {},
                  ),

                  const SizedBox(height: 24),

                  // Logout button
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        ref.read(authProvider.notifier).logout();
                      },
                      icon: const Icon(Icons.logout_rounded, color: Colors.red),
                      label: const Text('Sign Out',
                          style: TextStyle(color: Colors.red)),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.red),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),

                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(ThemeData theme, String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: theme.textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.bold,
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }

  Widget _buildSettingsTile({
    required ThemeData theme,
    required IconData icon,
    required String title,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 20, color: theme.colorScheme.onSurfaceVariant),
      ),
      title: Text(title, style: theme.textTheme.bodyLarge),
      subtitle: subtitle != null
          ? Text(subtitle,
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant))
          : null,
      trailing:
          trailing ?? const Icon(Icons.chevron_right_rounded, size: 20),
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
    );
  }
}
