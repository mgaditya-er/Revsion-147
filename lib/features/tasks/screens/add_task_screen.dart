import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../providers/task_provider.dart';

class AddTaskScreen extends ConsumerStatefulWidget {
  const AddTaskScreen({super.key});

  @override
  ConsumerState<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends ConsumerState<AddTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_isSubmitting) return; // Prevent multiple submissions

    setState(() => _isSubmitting = true);

    try {
      await ref
          .read(taskNotifierProvider.notifier)
          .addRevisionSet(
            title: _titleCtrl.text.trim(),
            notes: _notesCtrl.text.trim(),
          );

      // Check if mounted before showing snackbar and navigating
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Revision cycle created! Days 1, 4 & 7 scheduled.'),
          backgroundColor: AppTheme.primary,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      );

      // Navigate back only if still mounted
      if (mounted) {
        Navigator.pop(context);
      }
    } catch (e) {
      // Only show error if screen is still mounted
      if (!mounted) return;
      
      setState(() => _isSubmitting = false);
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${e.toString()}'),
          backgroundColor: AppTheme.danger,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final taskState = ref.watch(taskNotifierProvider);
    final isLoading = taskState.isLoading || _isSubmitting;

    return Scaffold(
      appBar: AppBar(
        title: const Text('New Topic'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: isLoading ? null : () => Navigator.pop(context),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            // Spaced repetition info banner
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.primaryMuted.withOpacity(0.4),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppTheme.primary.withOpacity(0.3),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.info_outline_rounded,
                    color: AppTheme.primary,
                    size: 18,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '1 — 4 — 7 Rule',
                          style: theme.textTheme.titleSmall?.copyWith(
                            color: AppTheme.primary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Three revision tasks will be auto-created: today (Day 1), in 3 days (Day 4), and in 6 days (Day 7).',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 300.ms),

            const SizedBox(height: 28),

            // Title field
            Text(
              'TOPIC',
              style: theme.textTheme.labelMedium?.copyWith(
                letterSpacing: 1.2,
                fontSize: 10,
              ),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _titleCtrl,
              autofocus: true,
              textCapitalization: TextCapitalization.sentences,
              style: theme.textTheme.titleLarge,
              decoration: const InputDecoration(
                hintText: 'e.g. Binary Search Trees',
              ),
              validator: (v) => v!.trim().isEmpty ? 'Topic is required' : null,
            ).animate().fadeIn(delay: 100.ms),

            const SizedBox(height: 20),

            // Notes field
            Text(
              'NOTES (OPTIONAL)',
              style: theme.textTheme.labelMedium?.copyWith(
                letterSpacing: 1.2,
                fontSize: 10,
              ),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _notesCtrl,
              maxLines: 4,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                hintText: 'Key points, page references, links...',
                alignLabelWithHint: true,
              ),
            ).animate().fadeIn(delay: 150.ms),

            const SizedBox(height: 32),

            // Preview of scheduled dates
            _SchedulePreview().animate().fadeIn(delay: 200.ms),

            const SizedBox(height: 32),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : _submit,
                child: isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppTheme.textPrimary,
                        ),
                      )
                    : const Text('Create Revision Cycle'),
              ),
            ).animate().fadeIn(delay: 250.ms),
          ],
        ),
      ),
    );
  }
}

/// Shows a preview of the 3 scheduled dates
class _SchedulePreview extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final now = DateTime.now();

    final dates = [
      (label: 'Day 1 — Today', date: now, color: AppTheme.day1Color),
      (
        label: 'Day 4 — ${_fmt(now.add(const Duration(days: 3)))}',
        date: now.add(const Duration(days: 3)),
        color: AppTheme.day4Color,
      ),
      (
        label: 'Day 7 — ${_fmt(now.add(const Duration(days: 6)))}',
        date: now.add(const Duration(days: 6)),
        color: AppTheme.day7Color,
      ),
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'REVISION SCHEDULE',
            style: theme.textTheme.labelMedium?.copyWith(
              letterSpacing: 1.2,
              fontSize: 10,
            ),
          ),
          const SizedBox(height: 14),
          for (final item in dates) ...[
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: item.color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 12),
                Text(item.label, style: theme.textTheme.bodyMedium),
              ],
            ),
            if (item != dates.last) const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }

  String _fmt(DateTime d) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${months[d.month - 1]} ${d.day}';
  }
}
