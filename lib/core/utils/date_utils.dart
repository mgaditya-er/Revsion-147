import 'package:intl/intl.dart';

/// Shared date formatting and comparison utilities
class DateUtils {
  DateUtils._();

  static String formatDate(DateTime date) =>
      DateFormat('MMM d, yyyy').format(date);

  static String formatDayMonth(DateTime date) =>
      DateFormat('MMMM d').format(date);

  static String formatShort(DateTime date) => DateFormat('MMM d').format(date);

  static String formatWeekday(DateTime date) => DateFormat('EEEE').format(date);

  static String formatMonthYear(DateTime date) =>
      DateFormat('MMMM yyyy').format(date);

  /// Returns true if two dates fall on the same calendar day
  static bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  /// Strips time component, returning midnight of that day
  static DateTime toMidnight(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  /// Get the first day of the month for a given date
  static DateTime firstDayOfMonth(DateTime date) =>
      DateTime(date.year, date.month, 1);

  /// Get the last day of the month
  static DateTime lastDayOfMonth(DateTime date) =>
      DateTime(date.year, date.month + 1, 0);
}
