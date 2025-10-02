import 'package:chat_app/core/model/message_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChatScrives {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;
  static Future<void> sendMessage(MessageModel message) async {
    final messageDoc = _db.collection('messages').doc();
    message.id = messageDoc.id;
    await messageDoc.set(message.toMap());
  }

  static Stream<List<MessageModel>> getMessages({
    required String currentUserId,
    required String reciverId,
  }) {
    final quertStream = _db
        .collection('messages')
        .where('reciverId', whereIn: [currentUserId, reciverId])
        .where('senderId', whereIn: [currentUserId, reciverId])
        .snapshots();
    return quertStream.map((snapshot) {
      return snapshot.docs
          .map((doc) => MessageModel.fromMap(doc.data()))
          .toList();
    });
  }

  static String getCurrentUserId() {
    return FirebaseAuth.instance.currentUser!.uid;
  }
}
