import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task_model.dart';
import '../providers/task_provider.dart';

class TaskDetailPage extends StatefulWidget {
  final Task task;
  const TaskDetailPage({super.key, required this.task});

  @override
  State<TaskDetailPage> createState() => _TaskDetailPageState();
}

class _TaskDetailPageState extends State<TaskDetailPage> {
  late TextEditingController _titleController;
  late TextEditingController _categoryController;
  late bool _isImportant;
  late bool _isUrgent;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task.title);
    _categoryController = TextEditingController(text: widget.task.category);
    _isImportant = widget.task.isImportant;
    _isUrgent = widget.task.isUrgent;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _categoryController.dispose();
    super.dispose();
  }

  void _onSave() {
    final updatedTask = Task(
      id: widget.task.id,
      title: _titleController.text,
      category: _categoryController.text,
      dueDate: widget.task.dueDate, 
      isDone: widget.task.isDone,
      isImportant: _isImportant,
      isUrgent: _isUrgent,
    );

    context.read<TaskProvider>().updateTask(updatedTask);

    Navigator.of(context).pop();
  }

  void _onDelete() {
    context.read<TaskProvider>().deleteTask(widget.task.id);

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Tugas'),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.delete_outline_rounded, color: theme.colorScheme.error),
            onPressed: _onDelete,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          TextField(
            controller: _titleController,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            decoration: const InputDecoration(
              labelText: 'Nama Tugas',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),

          TextField(
            controller: _categoryController,
            decoration: const InputDecoration(
              labelText: 'Kategori',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),

          SwitchListTile(
            title: const Text('Penting'),
            subtitle: const Text('Tugas ini berdampak besar pada tujuan Anda.'),
            value: _isImportant,
            onChanged: (val) => setState(() => _isImportant = val),
            activeColor: theme.colorScheme.primary,
          ),

          SwitchListTile(
            title: const Text('Mendesak'),
            subtitle: const Text('Tugas ini memiliki tenggat waktu dekat.'),
            value: _isUrgent,
            onChanged: (val) => setState(() => _isUrgent = val),
            activeColor: theme.colorScheme.error,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _onSave,
        icon: const Icon(Icons.save_rounded),
        label: const Text('Simpan Perubahan'),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}