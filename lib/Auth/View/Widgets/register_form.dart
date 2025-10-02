// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:chat_app/core/model/user_model.dart';
import 'package:chat_app/Auth/services/auth_screivce.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:chat_app/Auth/View/Widgets/custom_text_field.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({Key? key, required this.onRegistered}) : super(key: key);
  final void Function() onRegistered;
  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final passwordConfirmController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  int selectedPfpIndex = 0;
  List<String> pfp = [
    'assets/UsersPFP/Beer_profile.jpg',
    'assets/UsersPFP/Black_guy.png',
    'assets/UsersPFP/Cat_profile.webp',
    'assets/UsersPFP/Girl2_profile.webp',
    'assets/UsersPFP/Girl_profile.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 100,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: pfp.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final isSelected = index == selectedPfpIndex;
                  return GestureDetector(
                    onTap: () {
                      setState(() => selectedPfpIndex = index);
                    },
                    child: CircleAvatar(
                      radius: isSelected ? 45 : 35,
                      backgroundImage: AssetImage(pfp[index]),
                      backgroundColor: isSelected
                          ? Theme.of(
                              context,
                            ).colorScheme.primary.withOpacity(0.3)
                          : Colors.grey.withOpacity(0.2),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            CustomTextField(
              controller: nameController,
              hintText: 'DisplayName',
              isName: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Name is required';
                }
                return null;
              },
            ),
            const SizedBox(height: 15),
            CustomTextField(
              controller: emailController,
              hintText: 'Email',
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Email is required';
                }
                if (!RegExp(
                  r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                ).hasMatch(value)) {
                  return 'Enter a valid email';
                }
                return null;
              },
            ),
            const SizedBox(height: 15),
            CustomTextField(
              controller: passwordController,
              hintText: 'Password',
              isPassword: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Password is required';
                }
                if (value.length < 6) {
                  return 'Password must be at least 6 characters';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            CustomTextField(
              controller: passwordConfirmController,
              hintText: 'Confirm Password',
              isPassword: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Confirm Password is required';
                }
                if (value != passwordController.text) {
                  return 'Passwords do not match';
                }
                return null;
              },
            ),

            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  if (formKey.currentState!.validate()) {
                    try {
                      await FirebaseAuth.instance
                          .createUserWithEmailAndPassword(
                            email: emailController.text.trim(),
                            password: passwordController.text.trim(),
                          );
                      final user = FirebaseAuth.instance.currentUser;
                      if (user != null) {
                        final chatUser = UserChatModel(
                          id: user.uid,
                          pfp: pfp[selectedPfpIndex],
                          name: nameController.text.trim(),
                          email: user.email.toString(),
                        );
                        await AuthScreivce.saveUserToFirestore(chatUser);
                      }
                      widget.onRegistered();
                    } on FirebaseAuthException catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(e.message ?? 'Registration error'),
                        ),
                      );
                    }
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  'Register',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
