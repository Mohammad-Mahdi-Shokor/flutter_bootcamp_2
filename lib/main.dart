import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:session_1/Views/register_view.dart';

import 'Controllers/app_controller.dart';
import 'Views/counter_view.dart';
import 'Views/home_view.dart';
import 'Views/login_view.dart';
import 'Views/todo_view.dart';

import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';

Future<void> main() async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return UncontrolledProviderScope(
      container: appContainer,
      child: MaterialApp(
        debugShowCheckedModeBanner:
            false, // UI FIX 1: hide the red DEBUG banner
        home: RegisterView(),

        routes: {
          "/home": (ctx) => homeScreen(),
          "/toDo": (ctx) => TodoScreen(),
          "/counter": (ctx) => CounterView(),
          "/register": (ctx) => RegisterView(),
          "/login": (ctx) => LoginView(),
        },
      ),
    );
  }
}
