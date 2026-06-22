import 'package:get_it/get_it.dart';

import '../../features/task/data/datasources/task_local_data_source.dart';
import '../../features/task/data/datasources/task_remote_data_source.dart';
import '../../features/task/data/repositories/task_repository_impl.dart';
import '../../features/task/domain/repositories/task_repository.dart';
import '../../features/task/presentation/providers/task_provider.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerFactory(() => TaskProvider(repository: sl()));

  sl.registerLazySingleton<TaskRepository>(
        () => TaskRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );

  sl.registerLazySingleton<TaskRemoteDataSource>(
        () => MockTaskRemoteDataSourceImpl(),
  );

  sl.registerLazySingleton<TaskLocalDataSource>(
        () => TaskLocalDataSourceImpl(),
  );
}