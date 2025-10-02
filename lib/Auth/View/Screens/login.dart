import 'package:chat_app/Auth/View/Widgets/background_Auth.dart';
import 'package:chat_app/Auth/View/Widgets/login_form.dart';
import 'package:chat_app/Auth/View/Widgets/register_form.dart';
import 'package:chat_app/Auth/View/Widgets/switch_button.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isLogin = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          BackGroundApp(),
          Align(
            alignment: Alignment.bottomCenter,
            child: Material(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(60),
                topRight: Radius.circular(60),
              ),
              clipBehavior: Clip.antiAlias,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeInOut,
                color: Colors.white,
                width: double.infinity,
                height: isLogin ? 400 : 550,
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ToggleButton(
                          label: "Login",
                          icon: Icons.login_outlined,
                          selected: isLogin,
                          onTap: () {
                            setState(() => isLogin = true);
                          },
                        ),
                        const SizedBox(width: 30),
                        ToggleButton(
                          label: "Register",
                          icon: Icons.account_circle_outlined,
                          selected: !isLogin,
                          onTap: () {
                            setState(() => isLogin = false);
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Expanded(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        transitionBuilder: (child, animation) {
                          return FadeTransition(
                            opacity: animation,
                            child: child,
                          );
                        },
                        child: isLogin
                            ? const Center(
                                key: ValueKey("login"),
                                child: Padding(
                                  padding: EdgeInsets.all(25.0),
                                  child: LoginForm(),
                                ),
                              )
                            : Center(
                                key: ValueKey("register"),
                                child: Padding(
                                  padding: EdgeInsets.all(25.0),
                                  child: RegisterForm(
                                    onRegistered: () {
                                      setState(() => isLogin = true);
                                    },
                                  ),
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
