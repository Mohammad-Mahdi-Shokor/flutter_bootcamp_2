import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../model/user.dart';

class AccountController extends ChangeNotifier {
  fb.FirebaseAuth get _auth => fb.FirebaseAuth.instance;

  User? _user; // null = nobody signed in
  bool _isBusy = false; // true while Firebase works

  User? get user => _user;
  bool get isBusy => _isBusy;
  bool get isUserSignedIn => _user != null; // the whole UI switches on this

  // Firebase user -> our User
  User? _fromFirebase(fb.User? user) {
    if (user == null) return null;
    return User(
      uid: user.uid,
      name: user.displayName,
      email: user.email,
      creationTime: user.metadata.creationTime,
    );
  }

  // Firebase remembers who signed in on this device. On the web it needs a
  // moment, so we wait for its first answer.
  Future<void> restoreSession() async {
    final firebaseUser = await _auth.authStateChanges().first;
    _user = _fromFirebase(firebaseUser);
    notifyListeners();
  }

  Future<void> signIn(BuildContext context, String email, String password) {
    return _run(context, () {
      return _auth.signInWithEmailAndPassword(email: email, password: password);
    });
  }

  Future<void> register(
    BuildContext context,
    String name,
    String email,
    String password,
  ) {
    return _run(context, () async {
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Keep the name inside the Firebase account.
      await cred.user!.updateDisplayName(name);
      await cred.user!.reload();
    });
  }

  // Shared by both: spinner on -> do it -> load the user -> show errors ->
  // spinner off. `action` is a FUNCTION passed as a parameter.
  Future<void> _run(
    BuildContext context,
    Future<void> Function() action,
  ) async {
    try {
      _isBusy = true;
      notifyListeners();

      await action();
      _user = _fromFirebase(_auth.currentUser);
    } on fb.FirebaseAuthException catch (e) {
      // Wrong password, weak password, email already used... arrive here.
      // context.mounted: after an await the screen may be gone.
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.message ?? e.code)));
      }
    } finally {
      // finally runs whether it worked or failed, so the spinner always stops.
      _isBusy = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
    _user = null;
    notifyListeners(); // AuthGate rebuilds and shows the login screen
  }
}
