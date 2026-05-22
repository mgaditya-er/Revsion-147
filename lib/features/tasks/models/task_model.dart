import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

/// Revision stage indicates which repetition this task belongs to.
/// stage 1 = Day 1 (original learning)
/// stage 4 = Day 4 revision
/// stage 7 = Day 7 revision
enum RevisionStage { day1, day4, day7 }

/// Task completion status
enum TaskStatus { pending, completed }

/// Extension helpers for RevisionStage
extension RevisionStageExtension on RevisionStage {
  String get label {
    switch (this) {
      case RevisionStage.day1:
        return '1st Day Learning';
      case RevisionStage.day4:
        return '4th Day Revision';
      case RevisionStage.day7:
        return '7th Day Revision';
    }
  }

  String get shortLabel {
    switch (this) {
      case RevisionStage.day1:
        return 'Day 1';
      case RevisionStage.day4:
        return 'Day 4';
      case RevisionStage.day7:
        return 'Day 7';
    }
  }

  String get toJson => name;

  static RevisionStage fromJson(String value) {
    return RevisionStage.values.firstWhere(
      (e) => e.name == value,
      orElse: () => RevisionStage.day1,
    );
  }
}

extension TaskStatusExtension on TaskStatus {
  String get toJson => name;

  static TaskStatus fromJson(String value) {
    return TaskStatus.values.firstWhere(
      (e) => e.name == value,
      orElse: () => TaskStatus.pending,
    );
  }
}

/// Core Task model used throughout the app
class Task extends Equatable {
  final String id;
  final String title;
  final String notes;
  final DateTime scheduledDate;
  final TaskStatus status;
  final RevisionStage revisionStage;
  final String userId;

  /// The root task ID — all 3 revision tasks share the same groupId
  final String groupId;

  const Task({
    required this.id,
    required this.title,
    required this.notes,
    required this.scheduledDate,
    required this.status,
    required this.revisionStage,
    required this.userId,
    required this.groupId,
  });

  bool get isCompleted => status == TaskStatus.completed;
  bool get isPending => status == TaskStatus.pending;

  /// Convert Task to Firestore-compatible map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'notes': notes,
      'scheduledDate': Timestamp.fromDate(scheduledDate),
      'status': status.toJson,
      'revisionStage': revisionStage.toJson,
      'userId': userId,
      'groupId': groupId,
    };
  }

  /// Create Task from Firestore document snapshot
  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'] as String,
      title: map['title'] as String,
      notes: map['notes'] as String? ?? '',
      scheduledDate: (map['scheduledDate'] as Timestamp).toDate(),
      status: TaskStatusExtension.fromJson(map['status'] as String),
      revisionStage: RevisionStageExtension.fromJson(
        map['revisionStage'] as String,
      ),
      userId: map['userId'] as String,
      groupId: map['groupId'] as String,
    );
  }

  factory Task.fromSnapshot(DocumentSnapshot doc) {
    return Task.fromMap(doc.data() as Map<String, dynamic>);
  }

  /// Create a copy of Task with updated fields
  Task copyWith({
    String? id,
    String? title,
    String? notes,
    DateTime? scheduledDate,
    TaskStatus? status,
    RevisionStage? revisionStage,
    String? userId,
    String? groupId,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      notes: notes ?? this.notes,
      scheduledDate: scheduledDate ?? this.scheduledDate,
      status: status ?? this.status,
      revisionStage: revisionStage ?? this.revisionStage,
      userId: userId ?? this.userId,
      groupId: groupId ?? this.groupId,
    );
  }

  @override
  List<Object?> get props => [
    id,
    title,
    notes,
    scheduledDate,
    status,
    revisionStage,
    userId,
    groupId,
  ];
}
