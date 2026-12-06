import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference<Map<String, dynamic>> _users = FirebaseFirestore
      .instance
      .collection('users');

  Stream<QuerySnapshot<Map<String, dynamic>>> streamUsers() {
    return _users.orderBy('createdAt').snapshots();
  }

  Future<void> addUsers(String name, String description) async {
    await _users.add({
      'name': name,
      'description': description,
      'createdAt': DateTime.now().toIso8601String(),
    });
  }
}
