import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_local_data_source.dart';
import '../datasources/task_remote_data_source.dart';
import '../models/task_model.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskRemoteDataSource remoteDataSource;
  final TaskLocalDataSource localDataSource;

  TaskRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<List<TaskEntity>> getTasks() async {
    try {
      final localTasks = await localDataSource.getCachedTasks();
      final remoteTasks = await remoteDataSource.getTasks();
      if (remoteTasks.isEmpty && localTasks.isNotEmpty) {
        for (var task in localTasks) {
          await remoteDataSource.addTask(TaskModel.fromEntity(task));
        }

        return List<TaskEntity>.from(localTasks);
      }
      await localDataSource.cacheTasks(remoteTasks);
      return List<TaskEntity>.from(remoteTasks);
    } catch (e) {
      final localTasks = await localDataSource.getCachedTasks();
      if (localTasks.isNotEmpty) {
        return List<TaskEntity>.from(localTasks);
      } else {
        throw Exception('No internet connection and no cached data.');
      }
    }
  }

  @override
  Future<void> addTask(TaskEntity task) async {
    try {
      final model = TaskModel.fromEntity(task);
      await remoteDataSource.addTask(model);
      await localDataSource.cacheSingleTask(model);
    } catch (e) {
      throw Exception('Failed to add task: $e');
    }
  }

  @override
  Future<void> updateTaskStatus(String id, bool isDone) async {
    try {
      await remoteDataSource.updateTaskStatus(id, isDone);
      await localDataSource.updateCachedTaskStatus(id, isDone);
    } catch (e) {
      throw Exception('Failed to update task status: $e');
    }
  }
}