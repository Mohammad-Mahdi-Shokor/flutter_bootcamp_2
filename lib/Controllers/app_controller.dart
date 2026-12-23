import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:session_1/Controllers/counter_controller.dart';

import '../model/task.dart';
import 'task_controller.dart';
import 'user_controller.dart';

ProviderContainer appContainer = ProviderContainer();

final taskProvider = NotifierProvider<TaskController, List<Task>>(
  TaskController.new,
);
final counterProvider = ChangeNotifierProvider<CounterController>((ref) {
  return CounterController();
});

final userProvider = ChangeNotifierProvider<AccountController>((ref) {
  return AccountController();
});
