import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:task_tracker_app/features/task/domain/entities/task_entity.dart';
import 'package:task_tracker_app/features/task/domain/repositories/task_repository.dart';
import 'package:task_tracker_app/features/task/presentation/providers/task_provider.dart';

class MockTaskRepository extends Mock implements TaskRepository {
  @override
  Future<void> addTask(TaskEntity task) {
    return super.noSuchMethod(
      Invocation.method(#addTask, [task]),
      returnValue: Future.value(),
    );
  }

  @override
  Future<List<TaskEntity>> getTasks() => throw UnimplementedError();

  @override
  Future<void> updateTaskStatus(String id, bool isDone) => throw UnimplementedError();
}

void main() {
  late TaskProvider provider;
  late MockTaskRepository mockRepository;

  setUp(() {
    mockRepository = MockTaskRepository();
    provider = TaskProvider(repository: mockRepository);
  });

  final tTask = TaskEntity(
    id: '1',
    title: 'Test Task',
    description: 'Test Description',
    isDone: false,
    createdAt: DateTime.now(),
  );

  group('addTask', () {
    test('should add task to list when call to repository is successful', () async {
      when(mockRepository.addTask(tTask)).thenAnswer((_) => Future.value());

      final result = await provider.addTask(tTask);

      expect(result, true);
      expect(provider.tasks.length, 1);
      expect(provider.tasks.first, tTask);
    });

    test('should return false and set error message when call to repository fails', () async {
      when(mockRepository.addTask(tTask)).thenThrow(Exception('Server Failure'));

      final result = await provider.addTask(tTask);

      expect(result, false);
      expect(provider.errorMessage, contains('Failed'));
    });
  });
}