/// Enumeration for task urgency levels to drive color-coded UI badges.
enum TaskPriority { low, medium, high }

/// Data model representing a single task item in TanglawTask.
/// Using a structured model class ensures predictable state updates across screens.
class Task {
  final String id;
  final String title;
  final String description;
  final String category;
  final DateTime dueDate;
  final TaskPriority priority;
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    this.description = '',
    required this.category,
    required this.dueDate,
    this.priority = TaskPriority.medium,
    this.isCompleted = false,
  });

  /// Helper getter to check if an incomplete task has passed its due date.
  bool get isOverdue {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final due = DateTime(dueDate.year, dueDate.month, dueDate.day);
    return !isCompleted && due.isBefore(today);
  }
}
