import 'package:go_router/go_router.dart';

import '../../features/task/domain/entities/task_entity.dart';
import '../../features/task/presentation/pages/add_task_page.dart';
import '../../features/task/presentation/pages/task_detail_page.dart';
import '../../features/task/presentation/pages/task_list_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const TaskListPage(),
    ),
    GoRoute(
      path: '/add',
      builder: (context, state) => const AddTaskPage(),
    ),
    GoRoute(
      path: '/detail',
      builder: (context, state) {
        final task = state.extra as TaskEntity;
        return TaskDetailPage(task: task);
      },
    ),
  ],
);