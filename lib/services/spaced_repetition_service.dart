import 'package:uuid/uuid.dart';
import '../features/tasks/models/task_model.dart';

/// Service responsible for generating spaced repetition task sets.
///
/// The 1-4-7 rule: review material on day 1, day 4, and day 7 after learning.
/// Intervals are [0, 3, 6] days added to the base (today) date.
class SpacedRepetitionService {
  final _uuid = const Uuid();

  /// Default intervals for the 1-4-7 spaced repetition rule.
  /// Day 1 = today (offset 0), Day 4 = today+3, Day 7 = today+6
  static const List<int> defaultIntervals = [0, 3, 6];

  /// Maps interval offsets to their RevisionStage enum
  static const Map<int, RevisionStage> _intervalToStage = {
    0: RevisionStage.day1,
    3: RevisionStage.day4,
    6: RevisionStage.day7,
  };

  /// Generate a set of revision tasks for a given learning item.
  ///
  /// [title] - The topic or skill being learned
  /// [notes] - Optional notes about the learning item
  /// [userId] - The authenticated user's ID
  /// [baseDate] - The starting date (defaults to today)
  /// [intervals] - Day offsets for revisions (defaults to [0, 3, 6])
  ///
  /// Returns a list of 3 Task objects, one for each revision stage.
  List<Task> generateRevisionTasks({
    required String title,
    required String userId,
    String notes = '',
    DateTime? baseDate,
    List<int> intervals = defaultIntervals,
  }) {
    final now = baseDate ?? DateTime.now();
    // Normalize to midnight so date comparisons work correctly
    final today = DateTime(now.year, now.month, now.day);

    // All tasks in a revision group share the same groupId
    final groupId = _uuid.v4();

    return intervals.map((offsetDays) {
      final scheduledDate = today.add(Duration(days: offsetDays));
      final stage = _intervalToStage[offsetDays] ?? RevisionStage.day1;

      return Task(
        id: _uuid.v4(),
        title: title,
        notes: notes,
        scheduledDate: scheduledDate,
        status: TaskStatus.pending,
        revisionStage: stage,
        userId: userId,
        groupId: groupId,
      );
    }).toList();
  }

  /// Check if a date matches today (ignoring time component)
  bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }
}
