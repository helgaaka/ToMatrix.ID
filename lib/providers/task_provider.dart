import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../db/database_helper.dart';

class TaskProvider with ChangeNotifier {
  List<Task> _tasks = [];
  bool _isLoading = true;

  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  List<Task> get allTasks => _tasks;
  bool get isLoading => _isLoading;

  List<Task> get tasksSelesai => _tasks.where((t) => t.isDone).toList();
  List<Task> get tasksBelumSelesai => _tasks.where((t) => !t.isDone).toList();
  List<Task> get tugasMendesak => _tasks.where((t) => t.isUrgent && !t.isDone).toList();

  List<Task> get q1_PentingMendesak => _tasks.where((t) => t.quadrant == Quadrant.PentingMendesak && !t.isDone).toList();
  List<Task> get q2_PentingTdkMendesak => _tasks.where((t) => t.quadrant == Quadrant.PentingTdkMendesak && !t.isDone).toList();
  List<Task> get q3_TdkPentingMendesak => _tasks.where((t) => t.quadrant == Quadrant.TdkPentingMendesak && !t.isDone).toList();
  List<Task> get q4_TdkPentingTdkMendesak => _tasks.where((t) => t.quadrant == Quadrant.TdkPentingTdkMendesak && !t.isDone).toList();

  Future<void> loadTasks() async {
    _isLoading = true;
    notifyListeners();
    _tasks = await _dbHelper.queryAllTasks();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addTask(String title, bool isImportant, bool isUrgent, [DateTime? dueDate]) async {
    final newTask = Task(
      id: DateTime.now().toString(),
      title: title,
      dueDate: dueDate ?? DateTime.now(),
      isImportant: isImportant,
      isUrgent: isUrgent,
    );

    await _dbHelper.insert(newTask);
    _tasks.add(newTask);
    notifyListeners();
  }

  Future<void> toggleTaskDone(String id) async {
    final taskIndex = _tasks.indexWhere((t) => t.id == id);
    if (taskIndex == -1) return;

    final task = _tasks[taskIndex];
    task.isDone = !task.isDone;

    await _dbHelper.update(task);
    notifyListeners();
  }

  Future<void> updateTaskQuadrant(Task task, Quadrant newQuadrant) async {
    final taskIndex = _tasks.indexWhere((t) => t.id == task.id);
    if (taskIndex == -1) return;

    switch (newQuadrant) {
      case Quadrant.PentingMendesak:
        task.isImportant = true;
        task.isUrgent = true;
        break;
      case Quadrant.PentingTdkMendesak:
        task.isImportant = true;
        task.isUrgent = false;
        break;
      case Quadrant.TdkPentingMendesak:
        task.isImportant = false;
        task.isUrgent = true;
        break;
      case Quadrant.TdkPentingTdkMendesak:
        task.isImportant = false;
        task.isUrgent = false;
        break;
    }
    
    await _dbHelper.update(task);
    notifyListeners();
  }

  Future<void> updateTask(Task updatedTask) async {
    final taskIndex = _tasks.indexWhere((t) => t.id == updatedTask.id);
    if (taskIndex == -1) return;

    await _dbHelper.update(updatedTask);
    _tasks[taskIndex] = updatedTask;
    notifyListeners();
  }

  Future<void> deleteTask(String id) async {
    await _dbHelper.delete(id);
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
  }
}