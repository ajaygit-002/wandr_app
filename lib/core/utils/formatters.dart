import 'package:intl/intl.dart';

/// Utility formatters for currency, dates, and numbers.
class Formatters {
  Formatters._();

  static final _currencyFormat = NumberFormat.currency(
    symbol: '\$',
    decimalDigits: 2,
  );

  static final _compactCurrency = NumberFormat.compactCurrency(
    symbol: '\$',
    decimalDigits: 0,
  );

  static final _dateFormat = DateFormat('MMM dd, yyyy');
  static final _shortDateFormat = DateFormat('MMM dd');
  static final _dayMonth = DateFormat('dd MMM');

  /// Format as currency: $1,234.56
  static String currency(double amount) => _currencyFormat.format(amount);

  /// Format as compact currency: $1.2K
  static String compactCurrency(double amount) =>
      _compactCurrency.format(amount);

  /// Format date: Mar 24, 2026
  static String date(DateTime date) => _dateFormat.format(date);

  /// Format short date: Mar 24
  static String shortDate(DateTime date) => _shortDateFormat.format(date);

  /// Format day month: 24 Mar
  static String dayMonth(DateTime date) => _dayMonth.format(date);

  /// Format date range: Mar 24 - Mar 30
  static String dateRange(DateTime start, DateTime end) =>
      '${shortDate(start)} - ${shortDate(end)}';

  /// Format duration in days
  static String tripDuration(DateTime start, DateTime end) {
    final days = end.difference(start).inDays;
    if (days == 0) return '1 day';
    return '${days + 1} days';
  }

  /// Format rating: 4.5
  static String rating(double value) => value.toStringAsFixed(1);
}
