import 'package:chat_app/Auth/services/auth_screivce.dart';
import 'package:chat_app/Chats/services/chat_scrives.dart';
import 'package:chat_app/Chats/view/widgets/messageView.dart';
import 'package:chat_app/Chats/view/widgets/send_textField.dart';
import 'package:chat_app/core/model/message_model.dart';
import 'package:chat_app/core/model/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class ChatScreen extends StatefulWidget {
  final UserChatModel user;
  const ChatScreen({Key? key, required this.user}) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late final TextEditingController _textController;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController();
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = FirebaseAuth.instance.currentUser!;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_outlined, color: Colors.white),
        ),
        backgroundColor: Color(0xff081D35),
        title: Row(
          children: [
            Text(
              widget.user.name,
              style: GoogleFonts.lobster(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
                shadows: [
                  Shadow(
                    offset: const Offset(2, 2),
                    blurRadius: 6,
                    color: Colors.black.withOpacity(0.5),
                  ),
                ],
              ),
            ),
            SizedBox(width: 10),
            CircleAvatar(backgroundImage: AssetImage(widget.user.pfp)),
          ],
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/Auth/backgroundBlue.jpg'),
            filterQuality: FilterQuality.high,
            fit: BoxFit.cover,
          ),
        ),
        child: StreamBuilder<List<MessageModel>>(
          stream: ChatScrives.getMessages(
            currentUserId: AuthScreivce.getCurrentUserId(),
            reciverId: widget.user.id,
          ),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final messages = snapshot.data!;
            final sortedMessages = messages.toList()
              ..sort(
                (a, b) => DateTime.parse(
                  b.timestamp,
                ).compareTo(DateTime.parse(a.timestamp)),
              );

            return ListView.builder(
              reverse: true,
              itemCount: sortedMessages.length,
              itemBuilder: (context, index) {
                final message = sortedMessages[index];
                final isMe = message.senderId == currentUser.uid;
                return Column(
                  crossAxisAlignment: isMe
                      ? CrossAxisAlignment.end
                      : CrossAxisAlignment.start,
                  children: [
                    MessageView(isMe: isMe, message: message),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: Text(
                        _formatTime(message.timestamp),
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            children: [
              SendTextField(textController: _textController),
              IconButton(
                onPressed: () => _onFieldSubmitted(currentUser.uid),
                icon: const Icon(Icons.send_rounded),
                color: Theme.of(context).primaryColor,
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatTime(String isoTime) {
    final date = DateTime.parse(isoTime);
    return DateFormat.jm().format(date);
  }

  Future<void> _onFieldSubmitted(String senderId) async {
    final value = _textController.text.trim();
    if (value.isEmpty) return;

    final message = MessageModel(
      text: value,
      senderId: ChatScrives.getCurrentUserId(),
      reciverId: widget.user.id,
      timestamp: DateTime.now().toIso8601String(),
    );

    await ChatScrives.sendMessage(message);
    _textController.clear();
  }
}
