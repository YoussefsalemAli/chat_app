import 'package:chat_app/home/services/home_services.dart';
import 'package:chat_app/home/view/widgets/profile_dialog.dart';
import 'package:chat_app/home/view/widgets/search_bar.dart';
import 'package:chat_app/home/view/widgets/users_listView.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: HomeServices.getUsers(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 10),
                  Text('Loading...', style: TextStyle(fontSize: 30)),
                ],
              ),
            ),
          );
        }

        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Scaffold(body: Center(child: Text('No users found')));
        }

        final currentUserId = FirebaseAuth.instance.currentUser!.uid;
        final currentUser = snapshot.data!
            .where((user) => user.id == currentUserId)
            .toList();
        final users = snapshot.data!
            .where((user) => user.id != currentUserId)
            .toList();

        return Scaffold(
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
            child: Column(
              children: [
                Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          "Welcome ${currentUser.first.name}",
                          style: GoogleFonts.lobster(
                            color: Colors.white,
                            fontSize: 50,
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
                        SizedBox(width: 5),
                        ProfileDialog(
                          name: currentUser.first.name,
                          pfp: currentUser.first.pfp,
                        ),
                      ],
                    ),
                    SearchBarWidget(),
                  ],
                ),
                UsersListView(users: users),
              ],
            ),
          ),
        );
      },
    );
  }
}
