import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:session_1/Controllers/app_controller.dart';

import 'todo_view.dart';

class CounterView extends ConsumerWidget {
  const CounterView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    int counter = ref.watch(counterProvider).counter;

    return Scaffold(
      appBar: AppBar(
        title: Text("Counter Screen"),
        backgroundColor: Colors.yellow[200], // UI FIX 2: pale yellow app bar
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Counter:", style: TextStyle(fontSize: 30)),
            SizedBox(height: 20),
            Text(
              "$counter",
              style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
            ), // UI FIX 9: the number is the star, make it big

            SizedBox(height: 20),
            IconButton.filled(
              // UI FIX 10: filled = round coloured button
              onPressed: () {
                ref.read(counterProvider).addCounter();
              },
              icon: Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}
