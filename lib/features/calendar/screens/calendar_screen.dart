import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_theme.dart';
import '../../tasks/models/task_model.dart';
import '../../tasks/providers/task_provider.dart';

class CalendarScreen extends ConsumerWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final allTasksAsync = ref.watch(allTasksProvider);

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ACTIVITY',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: AppTheme.primary,
                        letterSpacing: 1.5,
                        fontSize: 11,
                      ),
                    ).animate().fadeIn(duration: 300.ms),
                    Text(
                      'Heatmap',
                      style: theme.textTheme.displayLarge,
                    ).animate().fadeIn(delay: 80.ms),
                    const SizedBox(height: 4),
                    Text(
                      'Your completion history at a glance',
                      style: theme.textTheme.bodyMedium,
                    ).animate().fadeIn(delay: 130.ms),
                  ],
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: allTasksAsync.when(
                loading: () => const Padding(
                  padding: EdgeInsets.only(top: 80),
                  child: Center(
                    child: CircularProgressIndicator(
                      color: AppTheme.primary,
                      strokeWidth: 2,
                    ),
                  ),
                ),
                error: (e, _) => Center(child: Text('Error: $e')),
                data: (tasks) => _MonthlyList(tasks: tasks),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// List of tasks for the current month (Grouped with smooth dropdown)
class _MonthlyList extends StatefulWidget {
  final List<Task> tasks;

  const _MonthlyList({required this.tasks});

  @override
  State<_MonthlyList> createState() => _MonthlyListState();
}

class _MonthlyListState extends State<_MonthlyList>
    with TickerProviderStateMixin {
  final Map<String, bool> _expandedMap = {};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final now = DateTime.now();

    // Filter current month
    final monthTasks = widget.tasks
        .where((t) =>
            t.scheduledDate.month == now.month &&
            t.scheduledDate.year == now.year)
        .toList()
      ..sort((a, b) => a.scheduledDate.compareTo(b.scheduledDate));

    if (monthTasks.isEmpty) {
      return Text(
        'No tasks this month yet.',
        style: theme.textTheme.bodyMedium,
      );
    }

    // Group by date
    final Map<String, List<Task>> grouped = {};

    for (final task in monthTasks) {
      final key =
          '${task.scheduledDate.year}-${task.scheduledDate.month}-${task.scheduledDate.day}';
      grouped.putIfAbsent(key, () => []).add(task);
    }

    final sortedKeys = grouped.keys.toList()
      ..sort((a, b) => a.compareTo(b));

    return Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 8), // 👈 CONTROL MARGIN HERE
  child: Column(
      children: sortedKeys.map((dateKey) {
        final tasks = grouped[dateKey]!;

        return _DateGroupTile(
          dateKey: dateKey,
          tasks: tasks,
          isExpanded: _expandedMap[dateKey] ?? false,
          onToggle: () {
            setState(() {
              _expandedMap[dateKey] = !(_expandedMap[dateKey] ?? false);
            });
          },
        );
      }).toList(),
    ));
  }
}

/// 🔥 Single Date Dropdown Tile (SMOOTH ANIMATION)
class _DateGroupTile extends StatefulWidget {
  final String dateKey;
  final List<Task> tasks;
  final bool isExpanded;
  final VoidCallback onToggle;

  const _DateGroupTile({
    required this.dateKey,
    required this.tasks,
    required this.isExpanded,
    required this.onToggle,
  });

  @override
  State<_DateGroupTile> createState() => _DateGroupTileState();
}

class _DateGroupTileState extends State<_DateGroupTile>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final firstTaskDate = widget.tasks.first.scheduledDate;
    final now = DateTime.now();

    String status;
    if (_isSameDate(firstTaskDate, now)) {
      status = 'Current';
    } else if (firstTaskDate.isBefore(now)) {
      status = 'Previous';
    } else {
      status = 'Upcoming';
    }

    final formattedDate = DateFormat('MMM d').format(firstTaskDate);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        children: [
          // 🔹 HEADER
          InkWell(
            onTap: widget.onToggle,
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  // LEFT → DATE
                  Expanded(
                    child: Text(
                      formattedDate,
                      style: theme.textTheme.titleMedium,
                    ),
                  ),

                  // RIGHT → STATUS
                  Text(
                    status,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: _statusColor(status),
                    ),
                  ),

                  const SizedBox(width: 8),

                  // 🔽 ARROW ANIMATION
                  AnimatedRotation(
                    turns: widget.isExpanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    child: const Icon(Icons.keyboard_arrow_down_rounded),
                  ),
                ],
              ),
            ),
          ),

          // 🔥 SMOOTH EXPAND AREA
          AnimatedSize(
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child: widget.isExpanded
                ? Column(
                    children: [
                      const Divider(height: 1),

                      ...widget.tasks.map((task) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                          child: Row(
                            children: [
                              // STATUS DOT
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: task.isCompleted
                                      ? AppTheme.success
                                      : AppTheme.surfaceElevated,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: task.isCompleted
                                        ? AppTheme.success
                                        : AppTheme.border,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),

                              // TITLE
                              Expanded(
                                child: Text(
                                  task.title,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: task.isCompleted
                                        ? AppTheme.textMuted
                                        : AppTheme.textPrimary,
                                    decoration: task.isCompleted
                                        ? TextDecoration.lineThrough
                                        : null,
                                  ),
                                ),
                              ),

                              // STAGE
                              Text(
                                task.revisionStage.shortLabel,
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                        );
                      }).toList(),

                      const SizedBox(height: 8),
                    ],
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  /// STATUS COLOR
  Color _statusColor(String status) {
    switch (status) {
      case 'Current':
        return AppTheme.primary;
      case 'Upcoming':
        return AppTheme.warning;
      case 'Previous':
        return AppTheme.textMuted;
      default:
        return AppTheme.textSecondary;
    }
  }

  bool _isSameDate(DateTime a, DateTime b) {
    return a.year == b.year &&
        a.month == b.month &&
        a.day == b.day;
  }
}

  String _dateKey(DateTime d) =>
      '${d.year}-${d.month}-${d.day}';

  String _getDateStatus(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final d = DateTime(date.year, date.month, date.day);

    if (d.isBefore(today)) return 'Previous';
    if (d == today) return 'Current';
    return 'Upcoming';
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Previous':
        return AppTheme.textMuted;
      case 'Current':
        return AppTheme.primary;
      case 'Upcoming':
        return AppTheme.warning;
      default:
        return AppTheme.primary;
    }
  }
