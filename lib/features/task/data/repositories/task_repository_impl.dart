import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_remote_data_source.dart';
import '../models/task_model.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskRemoteDataSource remoteDataSource;

  TaskRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<TaskEntity>> getTasks() async {
    try {
      final models = await remoteDataSource.getTasks();
      return models;
    } catch (e) {
      throw Exception('Failed to fetch tasks: $e');
    }
  }

  @override
  Future<void> addTask(TaskEntity task) async {
    try {
      final model = TaskModel.fromEntity(task);
      await remoteDataSource.addTask(model);
    } catch (e) {
      throw Exception('Failed to add task: $e');
    }
  }

  @override
  Future<void> updateTaskStatus(String id, bool isDone) async {
    try {
      await remoteDataSource.updateTaskStatus(id, isDone);
    } catch (e) {
      throw Exception('Failed to update task status: $e');
    }
  }
}