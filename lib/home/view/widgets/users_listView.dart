import 'package:chat_app/Chats/view/screens/chat_screen.dart';
import 'package:chat_app/core/model/user_model.dart';
import 'package:flutter/material.dart';

class UsersListView extends StatelessWidget {
  const UsersListView({super.key, required this.users});

  final List<UserChatModel> users;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final user = users[index];
          return Card(
            color: Theme.of(context).colorScheme.surface.withOpacity(0.8),
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50),
            ),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ChatScreen(user: user),
                  ),
                );
              },
              child: ListTile(
                title: Text(
                  user.name,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                subtitle: Text(
                  user.email,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                leading: CircleAvatar(
                  backgroundImage: AssetImage(user.pfp),
                  radius: 25,
                ),
              ),
            ),
          );
        },
        itemCount: users.length,
      ),
    );
  }
}
