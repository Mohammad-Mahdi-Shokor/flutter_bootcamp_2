class Task {
  String _taskName;
  String _notes;
  bool _status;

  //  Task({
  //     required String taskName,
  //     required bool status,
  //     required String notes,
  //   }) {
  //     _taskName=taskName;
  //   }
  Task({required String taskName, required bool status, required String notes})
    : _taskName = taskName,
      _status = status,
      _notes = notes;

  String get taskName => _taskName;

  bool get status => _status;

  String get notes => _notes;

  set taskName(String value) {
    _taskName = value;
  }

  set status(bool value) {
    _status = value;
  }

  set notes(String value) {
    _notes = value;
  }

  void changeState() {
    _status = !_status; // 1
    // if (_status) { // 2
    //   _status = false;
    // } else {
    //   _status = true;
    // }
  }
}
