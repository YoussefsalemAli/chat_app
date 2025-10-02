import 'package:chat_app/core/model/message_model.dart';
import 'package:flutter/material.dart';

class MessageView extends StatelessWidget {
  const MessageView({super.key, required this.isMe, required this.message});

  final bool isMe;
  final MessageModel message;

  @override
  Widget build(BuildContext context) {
    
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
        decoration: BoxDecoration(
          color: isMe
              ? Colors.blueAccent.withOpacity(0.9)
              : Colors.blueGrey.shade200,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(isMe ? 30 : 0),
            topRight: Radius.circular(isMe ? 0 : 30),
            bottomLeft: const Radius.circular(30),
            bottomRight: const Radius.circular(30),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 5,
              offset: const Offset(2, 2),
            ),
          ],
        ),
        child: Text(
          message.text,
          style: TextStyle(
            fontSize: 16,
            color: isMe ? Colors.white : Colors.black87,
          ),
        ),
      ),
    );
  }
}
