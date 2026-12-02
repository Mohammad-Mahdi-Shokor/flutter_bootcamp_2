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
        backgroundColor: Colors.yellow,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Counter:", style: TextStyle(fontSize: 30)),
            SizedBox(height: 20),
            Text("$counter", style: TextStyle(fontSize: 20)),

            SizedBox(height: 20),
            IconButton(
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
