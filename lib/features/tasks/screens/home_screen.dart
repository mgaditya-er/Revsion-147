import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_theme.dart';
import '../models/task_model.dart';
import '../providers/task_provider.dart';
import '../widgets/task_section.dart';
import '../widgets/empty_state_widget.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final todayAsync = ref.watch(todaysTasksProvider);
    final now = DateTime.now();

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // ── Header ───────────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      DateFormat('EEEE').format(now),
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppTheme.primary,
                        letterSpacing: 1.5,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ).animate().fadeIn(duration: 400.ms),
                    Text(
                      DateFormat('MMMM d').format(now),
                      style: theme.textTheme.displayLarge,
                    ).animate().fadeIn(delay: 80.ms, duration: 400.ms),
                    const SizedBox(height: 4),
                    Text(
                      'Your revision schedule for today',
                      style: theme.textTheme.bodyMedium,
                    ).animate().fadeIn(delay: 150.ms, duration: 400.ms),
                  ],
                ),
              ),
            ),

            // ── Tasks content ─────────────────────────────────────────────
            SliverToBoxAdapter(
              child: todayAsync.when(
                loading: () => const Padding(
                  padding: EdgeInsets.only(top: 80),
                  child: Center(
                    child: CircularProgressIndicator(
                      color: AppTheme.primary,
                      strokeWidth: 2,
                    ),
                  ),
                ),
                error: (e, _) => Padding(
                  padding: const EdgeInsets.all(24),
                  child: Center(
                    child: Text(
                      'Failed to load tasks: $e',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppTheme.danger,
                      ),
                    ),
                  ),
                ),
                data: (tasks) => _TaskBody(tasks: tasks),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushReplacementNamed(context,'/add-task'),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Topic'),
      ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.3, end: 0),
    );
  }
}

/// Inner widget that renders the three stage sections
class _TaskBody extends ConsumerWidget {
  final List<Task> tasks;

  const _TaskBody({required this.tasks});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final day1 = tasks.where((t) => t.revisionStage == RevisionStage.day1).toList();
    final day4 = tasks.where((t) => t.revisionStage == RevisionStage.day4).toList();
    final day7 = tasks.where((t) => t.revisionStage == RevisionStage.day7).toList();

    final hasAnything = tasks.isNotEmpty;

    if (!hasAnything) {
      return const EmptyStateWidget(
        icon: Icons.auto_stories_outlined,
        title: 'Nothing scheduled today',
        subtitle: 'Tap "Add Topic" to start a new revision cycle.',
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const SizedBox(height: 20),
          if (day1.isNotEmpty) ...[
            TaskSection(
              stage: RevisionStage.day1,
              tasks: day1,
              accentColor: AppTheme.day1Color,
            ).animate().fadeIn(delay: 200.ms),
            const SizedBox(height: 20),
          ],
          if (day4.isNotEmpty) ...[
            TaskSection(
              stage: RevisionStage.day4,
              tasks: day4,
              accentColor: AppTheme.day4Color,
            ).animate().fadeIn(delay: 280.ms),
            const SizedBox(height: 20),
          ],
          if (day7.isNotEmpty) ...[
            TaskSection(
              stage: RevisionStage.day7,
              tasks: day7,
              accentColor: AppTheme.day7Color,
            ).animate().fadeIn(delay: 360.ms),
          ],
        ],
      ),
    );
  }
}
