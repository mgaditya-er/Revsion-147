import 'package:revision147/features/tasks/models/task_model.dart';


/// Abstract repository interface for task data operations.
/// This decouples business logic from the data layer,
/// making it easy to swap Firebase for another backend if needed.
abstract class TaskRepository {
  /// Stream of tasks scheduled for a specific date for the given user
  Stream<List<Task>> getTasksForDate(String userId, DateTime date);

  /// Stream of all tasks for a user (used in calendar view)
  Stream<List<Task>> getAllTasks(String userId);

  /// Add a batch of tasks (used when creating a revision set)
  Future<void> addTasks(List<Task> tasks);

  /// Update a single task's status (complete/pending)
  Future<void> updateTaskStatus(String taskId, TaskStatus status);

  /// Delete all tasks in a revision group
  Future<void> deleteTaskGroup(String groupId, String userId);
}
