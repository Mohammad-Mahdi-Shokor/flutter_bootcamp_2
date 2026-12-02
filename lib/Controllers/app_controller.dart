import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:session_1/Controllers/counter_controller.dart';

import 'task_controller.dart';

ProviderContainer appContainer = ProviderContainer();

final taskProvider = ChangeNotifierProvider<TaskController>((ref) {
  return TaskController();
});

final counterProvider = ChangeNotifierProvider<CounterController>((ref) {
  return CounterController();
});
