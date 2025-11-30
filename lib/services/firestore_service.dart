import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final _db = FirebaseFirestore.instance;

  Stream<List<Map<String, dynamic>>> getInventory(String uid) {
    return _db
        .collection("inventory")
        .where("owner", isEqualTo: uid)
        .snapshots()
        .map((snap) => snap.docs.map((d) {
          final data = d.data();
          data['id'] = d.id;
          return data;
        }).toList());
  }

  Future<void> addItem(String uid, String name, int qty) async {
    await _db.collection("inventory").add({
      "name" : name,
      "qty": qty,
      "owner": uid,
      "createdAt": FieldValue.serverTimestamp(),
    });
  }

  Future<void> deleteItem(String id) async {
    await _db.collection("inventory").doc(id).delete();
  }
}