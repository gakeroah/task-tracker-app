import '../models/task_model.dart';

abstract class TaskRemoteDataSource {
  Future<List<TaskModel>> getTasks();
  Future<TaskModel> addTask(TaskModel task);
  Future<TaskModel> updateTaskStatus(String id, bool isDone);
}

class MockTaskRemoteDataSourceImpl implements TaskRemoteDataSource {
  final List<Map<String, dynamic>> _mockDatabase = [];

  @override
  Future<List<TaskModel>> getTasks() async {
    await Future.delayed(const Duration(seconds: 1));

    return _mockDatabase.map((json) => TaskModel.fromJson(json)).toList();
  }

  @override
  Future<TaskModel> addTask(TaskModel task) async {
    await Future.delayed(const Duration(milliseconds: 800));

    _mockDatabase.insert(0, task.toJson());
    return task;
  }

  @override
  Future<TaskModel> updateTaskStatus(String id, bool isDone) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final index = _mockDatabase.indexWhere((task) => task['id'] == id);
    if (index == -1) {
      throw Exception('Task with ID $id not found');
    }

    _mockDatabase[index]['isDone'] = isDone;
    return TaskModel.fromJson(_mockDatabase[index]);
  }
}