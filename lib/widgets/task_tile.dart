import 'package:flutter/material.dart';
import '../models/task_model.dart';

/// Aesthetic stationery-style card for each task with a colored priority bookmark,
/// soft pastel category pills, and swipe-to-delete gesture.
class TaskTile extends StatelessWidget {
  final Task task;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const TaskTile({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
  });

  /// Maps TaskPriority to aesthetic muted stationery colors.
  Color _priorityColor(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.high:
        return const Color(0xFFE11D48); // Soft Rose Red
      case TaskPriority.medium:
        return const Color(0xFFD97706); // Warm Amber Gold
      case TaskPriority.low:
        return const Color(0xFF0D9488); // Muted Sage Teal
    }
  }

  /// Formats DateTime into a clean YYYY-MM-DD string.
  String _formatDate(DateTime date) {
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '${date.year}-$m-$d';
  }

  @override
  Widget build(BuildContext context) {
    final accent = _priorityColor(task.priority);

    // Dismissible enables intuitive swipe-to-delete gesture with visual feedback.
    return Dismissible(
      key: ValueKey(task.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        margin: const EdgeInsets.symmetric(vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFFE11D48),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.delete_outline_rounded, color: Colors.white),
      ),
      onDismissed: (_) => onDelete(),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        decoration: BoxDecoration(
          color: task.isCompleted
              ? Colors.white.withValues(alpha: 0.75)
              : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: task.isCompleted
                ? Colors.grey.shade200
                : Colors.grey.shade300,
          ),
        ),
        child: IntrinsicHeight(
          child: Row(
            children: [
              // Left vertical priority bookmark strip
              Container(
                width: 5,
                decoration: BoxDecoration(
                  color: task.isCompleted ? Colors.grey.shade300 : accent,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    bottomLeft: Radius.circular(16),
                  ),
                ),
              ),
              Expanded(
                child: ListTile(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  leading: Checkbox(
                    value: task.isCompleted,
                    activeColor: const Color(0xFF1E293B),
                    onChanged: (_) => onToggle(),
                    shape: const CircleBorder(),
                  ),
                  title: Text(
                    task.title,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                      decoration:
                          task.isCompleted ? TextDecoration.lineThrough : null,
                      color: task.isCompleted
                          ? Colors.grey.shade500
                          : const Color(0xFF1E293B),
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (task.description.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          task.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          // Pastel Subject/Category Pill
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 9, vertical: 3),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEEF2FF),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              task.category,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF3730A3),
                              ),
                            ),
                          ),
                          // Priority Pill
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 9, vertical: 3),
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              task.priority.name.toUpperCase(),
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: accent,
                              ),
                            ),
                          ),
                          // Due Date Indicator
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.calendar_today_rounded,
                                size: 12,
                                color: task.isOverdue
                                    ? const Color(0xFFE11D48)
                                    : Colors.grey.shade600,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                task.isOverdue
                                    ? 'Overdue - ${_formatDate(task.dueDate)}'
                                    : _formatDate(task.dueDate),
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: task.isOverdue
                                      ? FontWeight.bold
                                      : FontWeight.w500,
                                  color: task.isOverdue
                                      ? const Color(0xFFE11D48)
                                      : Colors.grey.shade700,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
