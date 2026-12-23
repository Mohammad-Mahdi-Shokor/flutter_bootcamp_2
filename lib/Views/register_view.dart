// import 'package:flutter/material.dart' hide Scaffold, AppBar;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:session_1/Controllers/app_controller.dart';

class RegisterView extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends ConsumerState<RegisterView> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  Future<void> register() async {
    // var mySnackbar = SnackBar(
    //   content: Text("This is a test snackbar"),
    //   duration: Duration(seconds: 10),
    // );

    // ScaffoldMessenger.of(context).showSnackBar(mySnackbar);
    String name = nameController.text.trim();
    String email = emailController.text.trim();
    String password = passwordController.text;

    final account = ref.read(userProvider);
    account.register(context, name, email, password);

    if (mounted && account.isUserSignedIn) {
      Navigator.pushReplacementNamed(context, "/home");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Register"),
        backgroundColor: Colors.yellow[200], // UI FIX 2: pale yellow app bar
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Welcome!", style: TextStyle(fontSize: 40)),
          SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 32),
            child: TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Name",
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 32),
            child: TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 32),
            child: TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
              ),
            ),
          ),
          SizedBox(height: 7),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Already have an account?"),
              TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, "/login");
                },
                child: Text("Login"),
              ),
            ],
          ),

          SizedBox(height: 10),
          OutlinedButton(
            onPressed: () {
              register();
            },
            child: Text("Register"),
          ),
        ],
      ),
    );
  }
}
