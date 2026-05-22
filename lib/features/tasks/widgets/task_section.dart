import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../models/task_model.dart';
import 'task_card.dart';

/// A labeled section containing a list of task cards.
/// Used on the Home screen to group tasks by revision stage.
class TaskSection extends StatelessWidget {
  final RevisionStage stage;
  final List<Task> tasks;
  final Color accentColor;

  const TaskSection({
    super.key,
    required this.stage,
    required this.tasks,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final completedCount = tasks.where((t) => t.isCompleted).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section header row
        Row(
          children: [
            // Color accent dot
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: accentColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              stage.label.toUpperCase(),
              style: theme.textTheme.labelMedium?.copyWith(
                color: accentColor,
                letterSpacing: 1.2,
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            // Completion count badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: accentColor.withOpacity(0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '$completedCount/${tasks.length}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: accentColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),

        // Task cards
        Container(
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTheme.border),
          ),
          child: Column(
            children: [
              for (int i = 0; i < tasks.length; i++) ...[
                TaskCard(task: tasks[i], accentColor: accentColor),
                if (i < tasks.length - 1)
                  const Divider(height: 1, indent: 56),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
