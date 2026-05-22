import 'package:cloud_firestore/cloud_firestore.dart';
import '../../features/tasks/models/task_model.dart';
import 'task_repository.dart';

/// Firebase/Firestore implementation of TaskRepository.
///
/// Firestore structure:
/// collection: tasks
///   document: {taskId}
///     - id, title, notes, scheduledDate, status, revisionStage, userId, groupId
class FirebaseTaskRepository implements TaskRepository {
  final FirebaseFirestore _firestore;

  FirebaseTaskRepository({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  /// Reference to the top-level tasks collection
  CollectionReference<Map<String, dynamic>> get _tasksCollection =>
      _firestore.collection('tasks');

  @override
  Stream<List<Task>> getTasksForDate(String userId, DateTime date) {
    // Normalize date to midnight for accurate range query
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    return _tasksCollection
        .where('userId', isEqualTo: userId)
        .where(
          'scheduledDate',
          isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay),
        )
        .where(
          'scheduledDate',
          isLessThan: Timestamp.fromDate(endOfDay),
        )
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map((doc) => Task.fromSnapshot(doc)).toList(),
        );
  }

  @override
  Stream<List<Task>> getAllTasks(String userId) {
    return _tasksCollection
        .where('userId', isEqualTo: userId)
        .orderBy('scheduledDate', descending: false)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map((doc) => Task.fromSnapshot(doc)).toList(),
        );
  }

  @override
  Future<void> addTasks(List<Task> tasks) async {
    // Use a batch write for atomicity — all 3 tasks are written together
    final batch = _firestore.batch();

    for (final task in tasks) {
      final docRef = _tasksCollection.doc(task.id);
      batch.set(docRef, task.toMap());
    }

    await batch.commit();
  }

  @override
  Future<void> updateTaskStatus(String taskId, TaskStatus status) async {
    await _tasksCollection.doc(taskId).update({'status': status.name});
  }

  @override
  Future<void> deleteTaskGroup(String groupId, String userId) async {
    // Query all tasks with the same groupId then batch delete
    final snapshot =
        await _tasksCollection
            .where('groupId', isEqualTo: groupId)
            .where('userId', isEqualTo: userId)
            .get();

    final batch = _firestore.batch();
    for (final doc in snapshot.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();
  }
}
