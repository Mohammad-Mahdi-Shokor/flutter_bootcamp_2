// task name
// task notes
// isDone or not

import 'package:material_ui/material_ui.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  List<String> taskName = ['Buy Groceries', 'Project Refactor', 'Gym Session'];
  List<String> notes = ["note 1", "note 2", "note 3"];
  List<bool> isChecked = [false, false, false];

  void checkTask(int index) {
    setState(() {
      isChecked[index] = !isChecked[index];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Todo List Screen"),
        backgroundColor: Colors.yellow,
      ),

      body: Center(
        // child: SingleChildScrollView(
        // child: Container(
        //   color: Colors.red,
        //   padding: EdgeInsets.all(20),
        //   height: 150,
        //   width: 250,

        child: ListView.builder(
          itemCount: 3,
          itemBuilder: (BuildContext context, int index) {
            return Container(
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: const Color.fromARGB(255, 83, 173, 246),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      Text(
                        taskName[index],
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(notes[index]),
                    ],
                  ),
                  SizedBox(width: 50),
                  IconButton(
                    onPressed: () {
                      checkTask(index);
                    },
                    icon: Icon(
                      isChecked[index]
                          ? Icons.check_box
                          : Icons.check_box_outline_blank,
                    ),
                  ),
                ],
              ),
            );
          },

          // ),

          //   child: ListView(
          //     // child: Column(
          //     // mainAxisAlignment: MainAxisAlignment.center,
          //     children: [
          //       Container(
          //         margin: EdgeInsets.all(10),
          //         padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
          //         width: double.infinity,
          //         decoration: BoxDecoration(
          //           borderRadius: BorderRadius.circular(5),
          //           color: const Color.fromARGB(255, 83, 173, 246),
          //         ),
          //         child: Column(
          //           children: [
          //             Text(
          //               taskName[0],
          //               style: TextStyle(
          //                 fontSize: 20,
          //                 fontWeight: FontWeight.bold,
          //               ),
          //             ),
          //             Text(notes[0]),
          //           ],
          //         ),
          //       ),
          //       Container(
          //         margin: EdgeInsets.all(10),
          //         padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
          //         width: double.infinity,
          //         decoration: BoxDecoration(
          //           borderRadius: BorderRadius.circular(5),
          //           color: const Color.fromARGB(255, 83, 173, 246),
          //         ),
          //         child: Column(
          //           children: [
          //             Text(
          //               taskName[1],
          //               style: TextStyle(
          //                 fontSize: 20,
          //                 fontWeight: FontWeight.bold,
          //               ),
          //             ),
          //             Text(notes[1]),
          //           ],
          //         ),
          //       ),
          //       Container(
          //         margin: EdgeInsets.all(10),
          //         padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
          //         width: double.infinity,
          //         decoration: BoxDecoration(
          //           borderRadius: BorderRadius.circular(5),
          //           color: const Color.fromARGB(255, 83, 173, 246),
          //         ),
          //         child: Column(
          //           children: [
          //             Text(
          //               taskName[2],
          //               style: TextStyle(
          //                 fontSize: 20,
          //                 fontWeight: FontWeight.bold,
          //               ),
          //             ),
          //             Text(notes[2]),
          //           ],
          //         ),
          //       ),

          //       ElevatedButton(
          //         onPressed: () {
          //           Navigator.pop(context);
          //           // Navigator.pushReplacementNamed(context, "/home");
          //         },
          //         child: Text("Go back to home"),
          //       ),
          //     ],
          //   ),
        ),
      ),

      // ),
    );
  }
}
