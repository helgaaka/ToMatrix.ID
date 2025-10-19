import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task_model.dart';
import '../providers/task_provider.dart';
import '../screens/6_task_detail_page.dart'; 

class TaskCard extends StatelessWidget {
  final Task task;
  const TaskCard({super.key, required this.task});

  Color _getQuadrantColor(Quadrant quadrant, BuildContext context) {
    final theme = Theme.of(context);
    switch (quadrant) {
      case Quadrant.PentingMendesak:
        return theme.colorScheme.error;
      case Quadrant.PentingTdkMendesak:
        return theme.colorScheme.primary; 
      case Quadrant.TdkPentingMendesak:
        return Colors.orange; 
      case Quadrant.TdkPentingTdkMendesak:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      color: theme.colorScheme.surface,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Checkbox(
          value: task.isDone,
          onChanged: (bool? value) {
            context.read<TaskProvider>().toggleTaskDone(task.id);
          },
        ),
        title: Text(
          task.title,
          style: TextStyle(
            decoration: task.isDone ? TextDecoration.lineThrough : TextDecoration.none,
            color: task.isDone ? Colors.grey : theme.colorScheme.onSurface,
          ),
        ),
        subtitle: Text(task.category),
        trailing: Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: _getQuadrantColor(task.quadrant, context),
            shape: BoxShape.circle,
          ),
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => TaskDetailPage(task: task),
            ),
          );
        },
      ),
    );
  }
}