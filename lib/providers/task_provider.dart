import 'package:flutter/material.dart';

import '../models/task_model.dart';

/// Centralized state manager extending ChangeNotifier.
/// Separates business logic from UI widgets so screens rebuild only when data changes.
class TaskProvider extends ChangeNotifier {
  // Pre-populated academic tasks so the planner demonstrates immediate value on launch.
  final List<Task> _tasks = [
    Task(
      id: '1',
      title: 'Record PC16 Milestone 3 Video',
      description: 'Demonstrate all features and explain code architecture.',
      category: 'Academics',
      dueDate: DateTime.now(),
      priority: TaskPriority.high,
    ),
    Task(
      id: '2',
      title: 'Review Groupmates Inline Comments',
      description: 'Verify logic explanations across all Dart files.',
      category: 'Group Work',
      dueDate: DateTime.now().add(const Duration(days: 1)),
      priority: TaskPriority.medium,
    ),
    Task(
      id: '3',
      title: 'Submit Final Reflection Paragraph',
      description: 'Check 5-8 sentence requirement and TANGLAW alignment.',
      category: 'Academics',
      dueDate: DateTime.now().subtract(const Duration(days: 1)),
      priority: TaskPriority.high,
      isCompleted: true,
    ),
  ];

  String _searchQuery = '';
  String _selectedFilter = 'All'; // Options: 'All', 'Pending', 'Completed'

  String get selectedFilter => _selectedFilter;
  String get searchQuery => _searchQuery;

  /// Returns a filtered list of tasks based on active status chip and search text.
  List<Task> get filteredTasks {
    final query = _searchQuery.toLowerCase();
    return _tasks.where((task) {
      final matchesFilter =
          _selectedFilter == 'All' ||
          (_selectedFilter == 'Pending' && !task.isCompleted) ||
          (_selectedFilter == 'Completed' && task.isCompleted);

      final matchesSearch =
          task.title.toLowerCase().contains(query) ||
          task.description.toLowerCase().contains(query) ||
          task.category.toLowerCase().contains(query);

      return matchesFilter && matchesSearch;
    }).toList();
  }

  /// Metrics getters used by the Study Focus header and Progress screen.
  int get totalCount => _tasks.length;
  int get completedCount => _tasks.where((t) => t.isCompleted).length;
  int get pendingCount => totalCount - completedCount;
  double get completionRate =>
      totalCount == 0 ? 0.0 : completedCount / totalCount;

  /// Updates the active status filter and triggers a UI rebuild.
  void setFilter(String filter) {
    _selectedFilter = filter;
    notifyListeners();
  }

  /// Updates the live search query string and refreshes visible items.
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  /// Adds a new task to the top of the planner and notifies listening widgets.
  void addTask(Task task) {
    _tasks.insert(0, task);
    notifyListeners();
  }

  /// Toggles completion status of a specific task by ID.
  void toggleTaskStatus(String id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      _tasks[index].isCompleted = !_tasks[index].isCompleted;
      notifyListeners();
    }
  }

  /// Removes a task and returns its original index to support "Undo" restoration.
  int deleteTask(String id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      _tasks.removeAt(index);
      notifyListeners();
    }
    return index;
  }

  /// Restores a deleted task when the user taps "Undo" on the SnackBar.
  void insertTaskAt(int index, Task task) {
    final safeIndex = index.clamp(0, _tasks.length);
    _tasks.insert(safeIndex, task);
    notifyListeners();
  }
}
