import 'package:flutter/material.dart';
import '../providers/task_provider.dart';

/// Secondary screen displaying task completion analytics and productivity summary.
/// Demonstrates multi-screen navigation and reactive state consumption.
class StatsScreen extends StatelessWidget {
  final TaskProvider provider;

  const StatsScreen({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    final clampedRate = provider.completionRate.clamp(0.0, 1.0);
    final percent = (clampedRate * 100).round();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Column(
            children: [
              Text(
                'Overall Study Completion',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1E293B),
                    ),
              ),
              const SizedBox(height: 20),
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 130,
                    height: 130,
                    child: CircularProgressIndicator(
                      value: clampedRate,
                      strokeWidth: 11,
                      backgroundColor: Colors.grey.shade200,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Color(0xFF1E293B),
                      ),
                    ),
                  ),
                  Text(
                    '$percent%',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF1E293B),
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Text(
                percent == 100
                    ? 'All tasks completed! Great academic focus.'
                    : 'Keep going—stay consistent with your milestones.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade700),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            _MetricCard(
              label: 'Total Tasks',
              count: provider.totalCount,
              icon: Icons.list_alt_rounded,
              color: const Color(0xFF1E293B),
            ),
            const SizedBox(width: 12),
            _MetricCard(
              label: 'Pending',
              count: provider.pendingCount,
              icon: Icons.pending_actions_rounded,
              color: const Color(0xFFD97706),
            ),
            const SizedBox(width: 12),
            _MetricCard(
              label: 'Done',
              count: provider.completedCount,
              icon: Icons.check_circle_outline_rounded,
              color: const Color(0xFF0D9488),
            ),
          ],
        ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String label;
  final int count;
  final IconData icon;
  final Color color;

  const _MetricCard({
    required this.label,
    required this.count,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 26),
            const SizedBox(height: 8),
            Text(
              '$count',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E293B),
              ),
            ),
            Text(
              label,
              style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
            ),
          ],
        ),
      ),
    );
  }
}
