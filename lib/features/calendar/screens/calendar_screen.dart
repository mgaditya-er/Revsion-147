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
                data: (tasks) => _HeatmapBody(tasks: tasks),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeatmapBody extends StatelessWidget {
  final List<Task> tasks;

  const _HeatmapBody({required this.tasks});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Build completion map: date -> (completed count, total count)
    final Map<String, (int, int)> dayMap = {};

    for (final task in tasks) {
      final key = _dateKey(task.scheduledDate);
      final prev = dayMap[key] ?? (0, 0);
      dayMap[key] = (
        prev.$1 + (task.isCompleted ? 1 : 0),
        prev.$2 + 1,
      );
    }

    // Build 16 weeks of data (most recent)
    final now = DateTime.now();
    final startDate = now.subtract(const Duration(days: 7 * 16));

    // Statistics
    final totalCompleted = tasks.where((t) => t.isCompleted).length;
    final totalTasks = tasks.length;
    final activeDays = dayMap.values.where((v) => v.$2 > 0).length;

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stats row
          Row(
            children: [
              _StatCard(
                label: 'Completed',
                value: '$totalCompleted',
                color: AppTheme.success,
              ),
              const SizedBox(width: 12),
              _StatCard(
                label: 'Total Tasks',
                value: '$totalTasks',
                color: AppTheme.primary,
              ),
              const SizedBox(width: 12),
              _StatCard(
                label: 'Active Days',
                value: '$activeDays',
                color: AppTheme.warning,
              ),
            ],
          ).animate().fadeIn(delay: 200.ms),

          const SizedBox(height: 28),

          Text(
            'LAST 16 WEEKS',
            style: theme.textTheme.labelMedium?.copyWith(
              letterSpacing: 1.2,
              fontSize: 10,
            ),
          ),
          const SizedBox(height: 12),

          // Heatmap grid
          _HeatmapGrid(
            startDate: startDate,
            endDate: now,
            dayMap: dayMap,
          ).animate().fadeIn(delay: 300.ms),

          const SizedBox(height: 12),

          // Legend
          Row(
            children: [
              Text(
                'Less',
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(width: 6),
              ...[0.0, 0.25, 0.5, 0.75, 1.0].map(
                (intensity) => Padding(
                  padding: const EdgeInsets.only(left: 3),
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: _cellColor(intensity),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Text('More', style: theme.textTheme.bodySmall),
            ],
          ),

          const SizedBox(height: 32),

          // Monthly breakdown
          Text(
            'THIS MONTH',
            style: theme.textTheme.labelMedium?.copyWith(
              letterSpacing: 1.2,
              fontSize: 10,
            ),
          ),
          const SizedBox(height: 12),
          _MonthlyList(tasks: tasks).animate().fadeIn(delay: 400.ms),
        ],
      ),
    );
  }

  static String _dateKey(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  static Color _cellColor(double intensity) {
    if (intensity <= 0) return AppTheme.surfaceElevated;
    return Color.lerp(
      AppTheme.primary.withOpacity(0.3),
      AppTheme.primary,
      intensity,
    )!;
  }
}

/// The actual GitHub-style heatmap grid
class _HeatmapGrid extends StatelessWidget {
  final DateTime startDate;
  final DateTime endDate;
  final Map<String, (int, int)> dayMap;

  const _HeatmapGrid({
    required this.startDate,
    required this.endDate,
    required this.dayMap,
  });

  static String _dateKey(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  static Color _cellColor(double intensity) {
    if (intensity <= 0) return AppTheme.surfaceElevated;
    return Color.lerp(
      AppTheme.primary.withOpacity(0.3),
      AppTheme.primary,
      intensity,
    )!;
  }

  @override
  Widget build(BuildContext context) {
    // Build list of weeks
    // Each week = 7 days (Mon-Sun columns)
    final weeks = <List<DateTime?>>[];
    var current = startDate;

    // Align to Monday of the start week
    while (current.weekday != DateTime.monday) {
      current = current.subtract(const Duration(days: 1));
    }

    while (current.isBefore(endDate.add(const Duration(days: 1)))) {
      final week = <DateTime?>[];
      for (int i = 0; i < 7; i++) {
        if (current.isAfter(endDate)) {
          week.add(null);
        } else {
          week.add(current);
        }
        current = current.add(const Duration(days: 1));
      }
      weeks.add(week);
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Day labels
          Row(
            children: [
              const SizedBox(width: 24),
              ...weeks.take(1).map(
                (_) => const SizedBox(width: 0),
              ),
            ],
          ),
          // Grid columns (weeks)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: weeks.map((week) {
              return Padding(
                padding: const EdgeInsets.only(right: 3),
                child: Column(
                  children: week.map((day) {
                    if (day == null) {
                      return const SizedBox(width: 12, height: 15);
                    }
                    final key = _dateKey(day);
                    final data = dayMap[key];
                    double intensity = 0;
                    if (data != null && data.$2 > 0) {
                      intensity = data.$1 / data.$2;
                      if (data.$2 > 0 && data.$1 == 0) intensity = 0.1;
                    }
                    return Tooltip(
                      message: day == null
                          ? ''
                          : '${DateFormat('MMM d').format(day)}: ${data?.$1 ?? 0}/${data?.$2 ?? 0} done',
                      child: Container(
                        width: 12,
                        height: 12,
                        margin: const EdgeInsets.only(bottom: 3),
                        decoration: BoxDecoration(
                          color: _cellColor(intensity),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.25)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: theme.textTheme.displayMedium?.copyWith(
                color: color,
                fontSize: 24,
              ),
            ),
            const SizedBox(height: 2),
            Text(label, style: theme.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

/// List of tasks for the current month
class _MonthlyList extends StatelessWidget {
  final List<Task> tasks;

  const _MonthlyList({required this.tasks});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final now = DateTime.now();

    // Filter to current month only
    final monthTasks = tasks
        .where((t) => t.scheduledDate.month == now.month && t.scheduledDate.year == now.year)
        .toList()
      ..sort((a, b) => a.scheduledDate.compareTo(b.scheduledDate));

    if (monthTasks.isEmpty) {
      return Text(
        'No tasks this month yet.',
        style: theme.textTheme.bodyMedium,
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        children: [
          for (int i = 0; i < monthTasks.length; i++) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: monthTasks[i].isCompleted
                          ? AppTheme.success
                          : AppTheme.surfaceElevated,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: monthTasks[i].isCompleted
                            ? AppTheme.success
                            : AppTheme.border,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      monthTasks[i].title,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: monthTasks[i].isCompleted
                            ? AppTheme.textMuted
                            : AppTheme.textPrimary,
                        decoration: monthTasks[i].isCompleted
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                  ),
                  Text(
                    monthTasks[i].revisionStage.shortLabel,
                    style: theme.textTheme.bodySmall,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    DateFormat('MMM d').format(monthTasks[i].scheduledDate),
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            if (i < monthTasks.length - 1)
              const Divider(height: 1, indent: 36),
          ],
        ],
      ),
    );
  }
}
