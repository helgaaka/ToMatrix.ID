import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task_model.dart';
import '../providers/task_provider.dart';

class MatrixQuadrant extends StatefulWidget {
  final String title;
  final Quadrant quadrant; 
  final List<Task> tasks; 
  final Color color;

  const MatrixQuadrant({
    super.key,
    required this.title,
    required this.quadrant,
    required this.tasks,
    required this.color,
  });

  @override
  State<MatrixQuadrant> createState() => _MatrixQuadrantState();
}

class _MatrixQuadrantState extends State<MatrixQuadrant> {
  bool _isHovered = false; 

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = context.read<TaskProvider>();

    return DragTarget<Task>(
      onWillAccept: (data) {
        setState(() {
          _isHovered = true;
        });
        return true; 
      },
      onLeave: (data) {
        setState(() {
          _isHovered = false;
        });
      },
      onAccept: (task) {
        provider.updateTaskQuadrant(task, widget.quadrant);
        setState(() {
          _isHovered = false;
        });
      },
      builder: (context, candidateData, rejectedData) {
        return Card(
          color: _isHovered
              ? widget.color.withOpacity(0.3) 
              : theme.colorScheme.surface,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: widget.color,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
                child: Text(
                  '${widget.title} (${widget.tasks.length})',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              Expanded(
                child: widget.tasks.isEmpty
                    ? Center(child: Text('Kosong', style: TextStyle(color: Colors.grey)))
                    : ListView.builder(
                        padding: const EdgeInsets.all(8.0),
                        itemCount: widget.tasks.length,
                        itemBuilder: (context, index) {
                          final task = widget.tasks[index];
                          
                          return Draggable<Task>(
                            data: task, 
                            feedback: Opacity(
                              opacity: 0.8,
                              child: _buildTaskItem(task, theme, isFeedback: true),
                            ),
                            childWhenDragging: Opacity(
                              opacity: 0.3,
                              child: _buildTaskItem(task, theme),
                            ),
                            child: _buildTaskItem(task, theme),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTaskItem(Task task, ThemeData theme, {bool isFeedback = false}) {
    return Card(
      elevation: isFeedback ? 8 : 1,
      color: theme.scaffoldBackgroundColor,
      margin: const EdgeInsets.symmetric(vertical: 4.0),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(
          task.title,
          style: theme.textTheme.bodyMedium,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}