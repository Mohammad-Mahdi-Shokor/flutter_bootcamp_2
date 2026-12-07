class Task {
  const Task({required this.name, this.notes = '', this.done = false});
  final String name;
  final String notes;
  final bool done;

  Task copyWith({bool? done}) =>
      Task(name: name, notes: notes, done: done ?? this.done);
}
