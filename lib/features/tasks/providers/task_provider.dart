import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../auth/providers/auth_provider.dart';
import '../models/task_model.dart';

/// Stream of today's tasks, split by revision stage
final todaysTasksProvider = StreamProvider<List<Task>>((ref) {
  final user = ref.watch(currentUserProvider);
  if (user == null) return const Stream.empty();

  final repo = ref.watch(taskRepositoryProvider);
  final today = DateTime.now();
  return repo.getTasksForDate(user.uid, today);
});

/// All tasks for calendar heatmap view
final allTasksProvider = StreamProvider<List<Task>>((ref) {
  final user = ref.watch(currentUserProvider);
  if (user == null) return const Stream.empty();

  final repo = ref.watch(taskRepositoryProvider);
  return repo.getAllTasks(user.uid);
});

/// Filtered tasks for a specific revision stage (today only)
final tasksByStageProvider = Provider.family<List<Task>, RevisionStage>((
  ref,
  stage,
) {
  final tasksAsync = ref.watch(todaysTasksProvider);
  return tasksAsync.maybeWhen(
    data: (tasks) => tasks.where((t) => t.revisionStage == stage).toList(),
    orElse: () => [],
  );
});

/// State notifier for task operations (add, toggle, delete)
class TaskNotifier extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  /// Create a full revision set (3 tasks) for a new learning item
  Future<void> addRevisionSet({
    required String title,
    String notes = '',
  }) async {
    final user = ref.read(currentUserProvider);
    if (user == null) throw Exception('Not authenticated');

    final srService = ref.read(spacedRepetitionServiceProvider);
    final repo = ref.read(taskRepositoryProvider);

    final tasks = srService.generateRevisionTasks(
      title: title,
      notes: notes,
      userId: user.uid,
    );

    state = const AsyncLoading();
    try {
      await repo.addTasks(tasks);
      // Only update state if not already disposed/cancelled
      state = const AsyncData(null);
      // Invalidate task providers to refresh UI
      ref.invalidate(todaysTasksProvider);
      ref.invalidate(allTasksProvider);
    } catch (e, st) {
      state = AsyncError(e, st);
      rethrow; // Rethrow to let caller handle the error
    }
  }

  /// Toggle a task between pending and completed
  Future<void> toggleTaskStatus(Task task) async {
    final repo = ref.read(taskRepositoryProvider);
    final newStatus = task.isCompleted ? TaskStatus.pending : TaskStatus.completed;

    state = const AsyncLoading();
    try {
      await repo.updateTaskStatus(task.id, newStatus);
      state = const AsyncData(null);
      // Invalidate task providers to refresh UI
      ref.invalidate(todaysTasksProvider);
      ref.invalidate(allTasksProvider);
    } catch (e, st) {
      state = AsyncError(e, st);
      rethrow;
    }
  }

  /// Delete all tasks in a revision group
  Future<void> deleteGroup(String groupId) async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;

    final repo = ref.read(taskRepositoryProvider);
    state = const AsyncLoading();
    try {
      await repo.deleteTaskGroup(groupId, user.uid);
      state = const AsyncData(null);
      // Invalidate task providers to refresh UI
      ref.invalidate(todaysTasksProvider);
      ref.invalidate(allTasksProvider);
    } catch (e, st) {
      state = AsyncError(e, st);
      rethrow;
    }
  }
}

final taskNotifierProvider = AsyncNotifierProvider<TaskNotifier, void>(
  TaskNotifier.new,
);
