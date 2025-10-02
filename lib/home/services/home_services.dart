import 'package:chat_app/core/model/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class HomeServices {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;
  static Stream<List<UserChatModel>> getUsers() {
    final queryStream = _db.collection("users").snapshots();
    return queryStream.map((snapshot) {
      return snapshot.docs
          .map((doc) => UserChatModel.fromMap(doc.data()))
          .toList();
    });
  }
}
