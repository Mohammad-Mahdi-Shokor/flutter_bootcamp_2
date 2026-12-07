import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../model/task.dart';

class TaskController extends Notifier<List<Task>> {
  @override
  List<Task> build() => const [
    Task(notes: "note 1", name: 'Buy Groceries', done: false),
    Task(notes: "note 2", name: 'Task 2', done: false),
    Task(notes: "note 3", name: 'Task 3', done: false),
  ];

  void changeStatus(int index) {
    state = [
      for (int i = 0; i < state.length; i++)
        i == index ? state[i].copyWith(done: !state[i].done) : state[i],
    ];
  }
}
