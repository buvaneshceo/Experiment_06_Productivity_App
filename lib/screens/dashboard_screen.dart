import 'package:flutter/material.dart';

import '../data/app_data.dart';
import '../widgets/stat_card.dart';
import 'notes_screen.dart';
import 'time_tracker_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final completedTasks =
        tasks.where((task) => task.done).length;

    final totalTasks = tasks.length;

    final trackedMinutes =
        (secondsTrackedToday / 60).toStringAsFixed(0);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Productivity Dashboard',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Track your tasks, time and notes',
              style: TextStyle(
                fontSize: 15,
              ),
            ),

            const SizedBox(height: 24),

            Row(
              children: [
                Expanded(
                  child: StatCard(
                    'Tasks Done',
                    '$completedTasks/$totalTasks',
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: StatCard(
                    'Time Today',
                    '${trackedMinutes}m',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.task_alt,
                ),
                title: const Text(
                  'Total Tasks',
                ),
                subtitle: Text(
                  '$totalTasks tasks available',
                ),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.note_alt,
                ),
                title: const Text(
                  'Total Notes',
                ),
                subtitle: Text(
                  '${notes.length} notes available',
                ),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.timer,
                ),
                title: const Text(
                  'Tracked Time',
                ),
                subtitle: Text(
                  '$trackedMinutes minutes today',
                ),
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const TimeTrackerScreen(),
                    ),
                  );
                },
                icon: const Icon(
                  Icons.timer,
                ),
                label: const Text(
                  'Open Time Tracker',
                ),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const NotesScreen(),
                    ),
                  );
                },
                icon: const Icon(
                  Icons.notes,
                ),
                label: const Text(
                  'Open Notes',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}