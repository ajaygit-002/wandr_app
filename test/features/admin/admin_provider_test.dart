import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_first_app/features/admin/providers/admin_provider.dart';
import 'package:my_first_app/models/destination.dart';

void main() {
  group('AdminNotifier Tests', () {
    late ProviderContainer container;

    setUp(() {
      container = ProviderContainer();
    });

    tearDown(() {
      container.dispose();
    });

    test('initial state is correct', () {
      final state = container.read(adminProvider);
      expect(state.allDestinations, isNotEmpty);
      expect(state.activities, hasLength(3));
      expect(state.isLoading, isFalse);
    });

    test('deleteDestination removes destination and adds activity', () {
      final initialDestinations = container.read(adminProvider).allDestinations;
      final destinationToDelete = initialDestinations.first;
      
      container.read(adminProvider.notifier).deleteDestination(destinationToDelete.id);
      
      final state = container.read(adminProvider);
      expect(state.allDestinations.length, initialDestinations.length - 1);
      expect(state.allDestinations.any((d) => d.id == destinationToDelete.id), isFalse);
      expect(state.activities.first['title'], 'Destination Deleted');
      expect(state.activities.first['subtitle'], contains(destinationToDelete.name));
    });

    test('addActivity limits list to 10 items', () {
      final notifier = container.read(adminProvider.notifier);
      
      for (int i = 0; i < 15; i++) {
        notifier.addActivity('Test $i', 'Subtitle $i', 'icon');
      }
      
      final state = container.read(adminProvider);
      expect(state.activities.length, 10);
      expect(state.activities.first['title'], 'Test 14');
    });
  });
}
