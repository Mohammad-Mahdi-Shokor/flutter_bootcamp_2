import 'package:flutter/foundation.dart';

class CounterController extends ChangeNotifier {
  int counter = 0;

  void addCounter() {
    counter++;
    notifyListeners();
  }
}
