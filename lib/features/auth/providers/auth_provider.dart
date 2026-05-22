import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/firebase/firebase_task_repository.dart';
import '../../../data/firebase/task_repository.dart';
import '../../../services/spaced_repetition_service.dart';

/// Provides the current Firebase Auth user stream
final authStateProvider = StreamProvider<User?>((ref) {
  return FirebaseAuth.instance.authStateChanges();
});

/// Provides the current authenticated user (nullable)
final currentUserProvider = Provider<User?>((ref) {
  return ref.watch(authStateProvider).asData?.value;
});

/// Provides the TaskRepository implementation
final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  return FirebaseTaskRepository();
});

/// Provides the SpacedRepetitionService singleton
final spacedRepetitionServiceProvider = Provider<SpacedRepetitionService>(
  (ref) => SpacedRepetitionService(),
);
