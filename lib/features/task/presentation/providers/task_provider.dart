import 'package:flutter/material.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/task_repository.dart';

enum TaskState { initial, loading, loaded, error }

class TaskProvider extends ChangeNotifier {
  final TaskRepository repository;

  TaskProvider({required this.repository});

  TaskState _state = TaskState.initial;
  TaskState get state => _state;

  List<TaskEntity> _tasks = [];
  List<TaskEntity> get tasks => _tasks;

  String _errorMessage = '';
  String get errorMessage => _errorMessage;

  Future<void> fetchTasks() async {
    _state = TaskState.loading;
    notifyListeners();

    try {
      _tasks = await repository.getTasks();
      _state = TaskState.loaded;
    } catch (e) {
      _errorMessage = e.toString();
      _state = TaskState.error;
    }
    notifyListeners();
  }

  Future<bool> addTask(TaskEntity task) async {
    try {
      await repository.addTask(task);
      _tasks.insert(0, task);
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('ERROR ADD TASK: $e');
      _errorMessage = 'Failed to add task: $e';
      return false;
    }
  }

  Future<void> toggleTaskStatus(String id, bool currentStatus) async {
    try {
      final newStatus = !currentStatus;
      await repository.updateTaskStatus(id, newStatus);
      final index = _tasks.indexWhere((task) => task.id == id);
      if (index != -1) {
        _tasks[index] = _tasks[index].copyWith(isDone: newStatus);
        notifyListeners();
      }
    } catch (e) {
      _errorMessage = 'Failed to update status';
    }
  }
}