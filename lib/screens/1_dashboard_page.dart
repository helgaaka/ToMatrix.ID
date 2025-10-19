import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../widgets/custom_app_bar.dart';
import '5_pomodoro_page.dart';

class DashboardPage extends StatelessWidget {
  final String userName;
  const DashboardPage({Key? key, this.userName = ""}) : super(key: key);
  
  Widget _StatisticCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              title,
              style: TextStyle(
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _MatrixInfoCard({
    required String title,
    required int count,
    required Color color,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Text(
              count.toString(),
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final taskProvider = context.watch<TaskProvider>();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: const CustomAppBar(title: 'TaskMaster'),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const SizedBox(height: 24),

          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PomodoroPage()),
              );
            },
            child: Card(
              color: theme.colorScheme.primary,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'FOKUS SEKARANG',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onPrimary,
                          ),
                        ),
                        Text(
                          'Mulai Sesi Pomodoro',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onPrimary.withOpacity(0.8),
                          ),
                        ),
                      ],
                    ),
                    Icon(
                      Icons.play_circle_fill_rounded,
                      color: theme.colorScheme.onPrimary,
                      size: 40,
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          Text(
            'Statistik Tugas',
            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Icon(Icons.person, color: theme.colorScheme.primary),
                  const SizedBox(width: 8),
                  Text(
                    userName.isNotEmpty ? userName : 'Belum diisi',
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  _StatisticCard(
                    title: 'Total',
                    value: taskProvider.allTasks.length.toString(),
                    icon: Icons.assignment_outlined,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 16),
                  _StatisticCard(
                    title: 'Selesai',
                    value: taskProvider.allTasks.where((task) => task.isDone).length.toString(),
                    icon: Icons.task_alt_rounded,
                    color: Colors.green,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          Text(
            'Ringkasan Matrix',
            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _MatrixInfoCard(
                  title: 'Penting & Mendesak',
                  count: taskProvider.q1_PentingMendesak.length,
                  color: Theme.of(context).colorScheme.error,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _MatrixInfoCard(
                  title: 'Penting',
                  count: taskProvider.q2_PentingTdkMendesak.length,
                  color: Colors.orange,
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),
          Text(
            'Tugas Penting & Mendesak',
            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          if (taskProvider.q1_PentingMendesak.isEmpty)
            const Center(
              child: Text('Tidak ada tugas penting & mendesak. Kerja bagus!'),
            ),
          ...taskProvider.q1_PentingMendesak.map((task) {
            return Card(
              color: theme.colorScheme.surface,
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: Icon(Icons.error_rounded, color: theme.colorScheme.error),
                title: Text(task.title),
                subtitle: Text('${task.category} • ${task.dueDate.day}/${task.dueDate.month}/${task.dueDate.year}'),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}