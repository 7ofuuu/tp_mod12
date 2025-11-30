import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference users = FirebaseFirestore.instance.collection(
    'users',
  );
  //Read
  Stream<QuerySnapshot> getUsers() {
    return users.orderBy('timestamp', descending: true).snapshots();
  }

  //Create
  Future<void> createUsers(String name, String description) {
    return users.add({
      'name': name,
      'description': description,
      'timestamp': Timestamp.now(),
    });
  }
}
