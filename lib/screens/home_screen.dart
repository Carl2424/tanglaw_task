import 'package:flutter/material.dart';

import '../providers/task_provider.dart';
import '../widgets/add_task_sheet.dart';
import '../widgets/task_tile.dart';
import 'stats_screen.dart';

/// Main shell screen featuring a subtle academic dot-grid background,
/// a daily study planner header card, search, filters, and task list.
class HomeScreen extends StatefulWidget {
  final TaskProvider provider;

  const HomeScreen({super.key, required this.provider});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentTab = 0;

  /// Opens the modal bottom sheet and shows a floating SnackBar on save.
  void _openAddTaskModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFFFDFCFB),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => AddTaskSheet(
        onSave: (task) {
          widget.provider.addTask(task);
          final messenger = ScaffoldMessenger.of(context);
          messenger.clearSnackBars();
          messenger.showSnackBar(
            SnackBar(
              behavior: SnackBarBehavior.floating,
              content: Text('Added "${task.title}" to planner'),
            ),
          );
        },
      ),
    );
  }

  /// Returns a clean readable date string for the aesthetic study header.
  String _todayBanner() {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final now = DateTime.now();
    return '${months[now.month - 1]} ${now.day}, ${now.year}';
  }

  @override
  Widget build(BuildContext context) {
    // ListenableBuilder rebuilds cleanly whenever TaskProvider calls notifyListeners().
    return ListenableBuilder(
      listenable: widget.provider,
      builder: (context, _) {
        final tasks = widget.provider.filteredTasks;
        final progress = widget.provider.completionRate.clamp(0.0, 1.0);

        return Scaffold(
          appBar: AppBar(
            title: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.auto_stories_rounded,
                    color: Color(0xFFFDE68A),
                    size: 18,
                  ),
                ),
                const SizedBox(width: 10),
                const Text(
                  'TanglawTask',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.4,
                  ),
                ),
              ],
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Text(
                      _todayBanner(),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade800,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          // CustomPaint renders the subtle dot-grid school notebook background.
          body: CustomPaint(
            painter: AcademicGridPainter(),
            child: _currentTab == 0
                ? Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        // Aesthetic Daily Study Focus Card
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF1E293B), Color(0xFF334155)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Academic Study Planner',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withValues(
                                        alpha: 0.15,
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      '${widget.provider.completedCount}/${widget.provider.totalCount} Done',
                                      style: const TextStyle(
                                        color: Color(0xFFFDE68A),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Stay organized across lectures, group work, and deadlines.',
                                style: TextStyle(
                                  color: Colors.grey.shade300,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 12),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: LinearProgressIndicator(
                                  value: progress,
                                  minHeight: 7,
                                  backgroundColor: Colors.white.withValues(
                                    alpha: 0.2,
                                  ),
                                  valueColor:
                                      const AlwaysStoppedAnimation<Color>(
                                        Color(0xFFFBBF24),
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Aesthetic Pill Search Bar
                        TextField(
                          onChanged: widget.provider.setSearchQuery,
                          decoration: InputDecoration(
                            hintText: 'Search notes, subjects, or tasks...',
                            hintStyle: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade500,
                            ),
                            prefixIcon: Icon(
                              Icons.search_rounded,
                              color: Colors.grey.shade600,
                            ),
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 0,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide(
                                color: Colors.grey.shade300,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: const BorderSide(
                                color: Color(0xFF1E293B),
                                width: 1.4,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        // Filter Chips
                        Row(
                          children: ['All', 'Pending', 'Completed'].map((
                            filter,
                          ) {
                            final selected =
                                widget.provider.selectedFilter == filter;
                            return Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ChoiceChip(
                                label: Text(
                                  filter,
                                  style: TextStyle(
                                    color: selected
                                        ? Colors.white
                                        : const Color(0xFF1E293B),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                selected: selected,
                                showCheckmark: false,
                                onSelected: (_) =>
                                    widget.provider.setFilter(filter),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 6),
                        // Task List with Empty-State Handling
                        Expanded(
                          child: tasks.isEmpty
                              ? Center(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.edit_note_rounded,
                                        size: 56,
                                        color: Colors.grey.shade400,
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        'Your study page is clear!',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: Colors.grey.shade600,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : ListView.builder(
                                  padding: const EdgeInsets.only(bottom: 80),
                                  itemCount: tasks.length,
                                  itemBuilder: (context, index) {
                                    final task = tasks[index];
                                    return TaskTile(
                                      task: task,
                                      onToggle: () => widget.provider
                                          .toggleTaskStatus(task.id),
                                      onDelete: () {
                                        final removedIndex = widget.provider
                                            .deleteTask(task.id);
                                        final messenger = ScaffoldMessenger.of(
                                          context,
                                        );
                                        messenger.clearSnackBars();
                                        messenger.showSnackBar(
                                          SnackBar(
                                            behavior: SnackBarBehavior.floating,
                                            content: Text(
                                              'Removed "${task.title}"',
                                            ),
                                            action: SnackBarAction(
                                              label: 'UNDO',
                                              onPressed: () =>
                                                  widget.provider.insertTaskAt(
                                                    removedIndex,
                                                    task,
                                                  ),
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  },
                                ),
                        ),
                      ],
                    ),
                  )
                : StatsScreen(provider: widget.provider),
          ),
          floatingActionButton: _currentTab == 0
              ? FloatingActionButton.extended(
                  onPressed: _openAddTaskModal,
                  backgroundColor: const Color(0xFF1E293B),
                  foregroundColor: Colors.white,
                  icon: const Icon(Icons.add_rounded),
                  label: const Text('Add Task'),
                )
              : null,
          bottomNavigationBar: NavigationBar(
            backgroundColor: Colors.white,
            elevation: 3,
            selectedIndex: _currentTab,
            onDestinationSelected: (index) =>
                setState(() => _currentTab = index),
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.menu_book_outlined),
                selectedIcon: Icon(Icons.menu_book_rounded),
                label: 'Planner',
              ),
              NavigationDestination(
                icon: Icon(Icons.insights_outlined),
                selectedIcon: Icon(Icons.insights_rounded),
                label: 'Progress',
              ),
            ],
          ),
        );
      },
    );
  }
}

/// CustomPainter that draws a subtle dot-grid background resembling
/// an aesthetic study journal or academic planner page.
class AcademicGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFCBD5E1).withValues(alpha: 0.55)
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 1.6;

    const spacing = 22.0;
    for (double x = 16; x < size.width; x += spacing) {
      for (double y = 12; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), 1.0, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
