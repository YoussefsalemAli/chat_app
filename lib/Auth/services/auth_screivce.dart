import 'package:chat_app/core/model/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthScreivce {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;
  static Future<void> saveUserToFirestore(UserChatModel user) async {
    final userDoc = _db.collection("users").doc(user.id);
    await userDoc.set(user.toMap(), SetOptions(merge: true));
  }

  static Future<void> signOut() async {
    await FirebaseAuth.instance.signOut();
  }

  static String getCurrentUserId() {
    return FirebaseAuth.instance.currentUser!.uid;
  }
}
