import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/task.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  static const String _tasksBoxName = 'tasks';
  late Box<Task> _tasksBox;

  Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(TaskAdapter());
    _tasksBox = await Hive.openBox<Task>(_tasksBoxName);
  }

  ValueListenable<Box<Task>> get listenable => _tasksBox.listenable();

  // --- Tasks ---
  List<Task> getAllTasks() => _tasksBox.values.toList();

  List<Task> getTasksByDate(DateTime date) {
    return _tasksBox.values.where((task) {
      final d = task.dueDate ?? task.createdAt;
      return d.year == date.year && d.month == date.month && d.day == date.day;
    }).toList();
  }

  Future<void> saveTask(Task task) async {
    await _tasksBox.put(task.id, task);
  }

  Future<void> deleteTask(String id) async {
    await _tasksBox.delete(id);
  }

  Future<void> updateTask(Task task) async {
    await _tasksBox.put(task.id, task);
  }

  // --- Analytics ---
  Map<String, int> getWeeklyCompletionData() {
    final now = DateTime.now();
    final result = <String, int>{};
    for (int i = 6; i >= 0; i--) {
      final day = now.subtract(Duration(days: i));
      final key = '${day.month}/${day.day}';
      final tasks = getTasksByDate(day);
      result[key] = tasks.where((t) => t.isCompleted).length;
    }
    return result;
  }

  Map<String, int> getCategoryBreakdown() {
    final all = getAllTasks();
    final result = <String, int>{};
    for (final task in all) {
      result[task.category] = (result[task.category] ?? 0) + 1;
    }
    return result;
  }

  int getTodayTotal() => getTasksByDate(DateTime.now()).length;
  int getTodayCompleted() =>
      getTasksByDate(DateTime.now()).where((t) => t.isCompleted).length;
}
