
import 'package:flutter/material.dart';

class SendTextField extends StatelessWidget {
  const SendTextField({
    super.key,
    required TextEditingController textController,
  }) : _textController = textController;

  final TextEditingController _textController;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TextField(
        controller: _textController,
        decoration: InputDecoration(
          hintText: "Type a message...",
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 10,
          ),
        ),
      ),
    );
  }
}
