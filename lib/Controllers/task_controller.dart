import 'package:flutter/foundation.dart';

import '../model/task.dart';

class TaskController extends ChangeNotifier {
  List<Task> tasks = [
    Task(notes: "note 1", taskName: 'Buy Groceries', status: false),
    Task(notes: "note 2", taskName: 'Task 2', status: false),
    Task(notes: "note 3", taskName: 'Task 3', status: false),
  ];

  void changeStatus(int index) {
    tasks[index].changeState();
    notifyListeners();
  }
}
