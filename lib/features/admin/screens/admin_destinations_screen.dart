import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/utils/responsive.dart';
import '../providers/admin_provider.dart';

/// Admin screen for managing destinations.
class AdminDestinationsScreen extends ConsumerWidget {
  const AdminDestinationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final destinations = ref.watch(adminProvider).allDestinations;
    final hPad = Responsive.horizontalPadding(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Destinations'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_rounded),
            onPressed: () {}, // Add new destination
          ),
        ],
      ),
      body: ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 16),
        itemCount: destinations.length,
        itemBuilder: (context, index) {
          final destination = destinations[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CachedNetworkImage(
                  imageUrl: destination.imageUrls.first,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                  memCacheWidth: 100,
                ),
              ),
              title: Text(destination.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${destination.country} • \$${destination.pricePerDay}/day'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit_outlined, size: 20),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline_rounded, size: 20, color: Colors.red),
                    onPressed: () => ref.read(adminProvider.notifier).deleteDestination(destination.id),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
