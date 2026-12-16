import 'package:cloud_firestore/cloud_firestore.dart';

class CrudFirestore {
  FirebaseFirestore get _db => FirebaseFirestore.instance;

  Future<Map<String, dynamic>?> getDocument(
    String collection,
    String id,
  ) async {
    final snap = await _db.collection(collection).doc(id).get();

    if (snap.exists) {
      return snap.data();
    } else {
      return null;
    }
  }

  Future<void> setDocument(
    String collection,
    String id,
    Map<String, dynamic> data,
  ) async {
    await _db.collection(collection).doc(id).set(data, SetOptions(merge: true));
  }
}
