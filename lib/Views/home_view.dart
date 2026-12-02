import 'package:material_ui/material_ui.dart';

import 'todo_view.dart';

class homeScreen extends StatelessWidget {
  const homeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Screen"),
        backgroundColor: Colors.yellow,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Welcome", style: TextStyle(fontSize: 30)),
            // ElevatedButton(onPressed: () {}, child: Text("")),
            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                // Navigator.pushReplacementNamed(context, "/toDo");
                Navigator.pushNamed(context, "/toDo");
                //  Navigator.pushReplacement(
                //   context,
                //   MaterialPageRoute(builder: (ctx) => TodoScreen()),
                // );
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(builder: (ctx) => TodoScreen()),
                // );
              },
              child: Text("Go to To-DO List", style: TextStyle(fontSize: 30)),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, "/counter");
              },
              child: Text("Go to Counter Page", style: TextStyle(fontSize: 30)),
            ),
          ],
        ),
      ),
    );
  }
}
