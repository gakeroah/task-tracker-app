import 'package:hive_ce/hive_ce.dart';
import '../models/task_model.dart';

abstract class TaskLocalDataSource {
  Future<void> cacheTasks(List<TaskModel> tasks);
  Future<List<TaskModel>> getCachedTasks();
  Future<void> cacheSingleTask(TaskModel task);
  Future<void> updateCachedTaskStatus(String id, bool isDone);
}

class TaskLocalDataSourceImpl implements TaskLocalDataSource {
  static const String boxName = 'tasks_box';

  Box get _box => Hive.box(boxName);

  @override
  Future<void> cacheTasks(List<TaskModel> tasks) async {
    await _box.clear();
    for (var task in tasks) {
      await _box.put(task.id, task.toJson());
    }
  }

  @override
  Future<List<TaskModel>> getCachedTasks() async {
    final tasks = _box.values.map((e) {
      return TaskModel.fromJson(Map<String, dynamic>.from(e));
    }).toList();

    tasks.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return tasks;
  }

  @override
  Future<void> cacheSingleTask(TaskModel task) async {
    await _box.put(task.id, task.toJson());
  }

  @override
  Future<void> updateCachedTaskStatus(String id, bool isDone) async {
    final taskMap = _box.get(id);
    if (taskMap != null) {
      final Map<String, dynamic> updatedMap = Map<String, dynamic>.from(taskMap);
      updatedMap['isDone'] = isDone;
      await _box.put(id, updatedMap);
    }
  }
}