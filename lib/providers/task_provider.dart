import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../core/database/task_database.dart';

class TaskProvider with ChangeNotifier {
  List<Task> _tasks = [];
  List<Task> get tasks => _tasks;

  Future<void> loadTasks() async {
    try {
      _tasks = await TaskDatabase.instance.getTasks();
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading tasks: $e');
    }
  }

  Future<void> addTask(String title) async {
    if (title.trim().isEmpty) return;
    try {
      await TaskDatabase.instance.insertTask(Task(title: title.trim()));
      await loadTasks();
    } catch (e) {
      debugPrint('Error adding task: $e');
    }
  }

  Future<void> toggleTask(Task task) async {
    try {
      final updated = task.copyWith(isCompleted: !task.isCompleted);
      await TaskDatabase.instance.updateTask(updated);
      await loadTasks();
    } catch (e) {
      debugPrint('Error toggling task: $e');
    }
  }

  Future<void> deleteTask(int id) async {
    try {
      await TaskDatabase.instance.deleteTask(id);
      await loadTasks();
    } catch (e) {
      debugPrint('Error deleting task: $e');
    }
  }

  Future<void> updateTask(Task task) async {
    try {
      await TaskDatabase.instance.updateTask(task);
      await loadTasks();
    } catch (e) {
      debugPrint('Error updating task: $e');
    }
  }
}