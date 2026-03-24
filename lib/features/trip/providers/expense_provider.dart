import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/expense.dart';
import '../../../services/mock_data.dart';
import 'package:uuid/uuid.dart';

class ExpenseNotifier extends StateNotifier<List<Expense>> {
  ExpenseNotifier() : super(MockData.expenses);

  final _uuid = const Uuid();

  /// Add a new expense.
  void addExpense({
    required String tripId,
    required String title,
    required double amount,
    required String category,
    String notes = '',
  }) {
    final expense = Expense(
      id: 'exp_${_uuid.v4().substring(0, 8)}',
      tripId: tripId,
      title: title,
      amount: amount,
      category: category,
      date: DateTime.now(),
      notes: notes,
    );
    state = [...state, expense];
  }

  /// Delete an expense.
  void deleteExpense(String expenseId) {
    state = state.where((e) => e.id != expenseId).toList();
  }

  /// Get total expenses for a trip.
  double getTotalForTrip(String tripId) {
    return state
        .where((e) => e.tripId == tripId)
        .fold(0.0, (sum, e) => sum + e.amount);
  }

  /// Get expenses grouped by category for a trip.
  Map<String, double> getCategoryBreakdown(String tripId) {
    final tripExpenses = state.where((e) => e.tripId == tripId);
    final breakdown = <String, double>{};
    for (final expense in tripExpenses) {
      breakdown[expense.category] =
          (breakdown[expense.category] ?? 0) + expense.amount;
    }
    return breakdown;
  }
}

final expenseProvider =
    StateNotifierProvider<ExpenseNotifier, List<Expense>>((ref) {
  return ExpenseNotifier();
});

/// Expenses filtered by trip.
final expensesByTripProvider =
    Provider.family<List<Expense>, String>((ref, tripId) {
  return ref.watch(expenseProvider).where((e) => e.tripId == tripId).toList();
});

/// Total expense for a trip.
final tripTotalExpenseProvider =
    Provider.family<double, String>((ref, tripId) {
  return ref
      .watch(expensesByTripProvider(tripId))
      .fold(0.0, (sum, e) => sum + e.amount);
});
