import 'package:auth_ui_2/presentation/auth/signup_screen.dart';
import 'package:auth_ui_2/presentation/components/my_appbar.dart';
import 'package:auth_ui_2/presentation/components/my_buttons.dart';
import 'package:auth_ui_2/presentation/components/my_input.dart';
import 'package:auth_ui_2/presentation/components/my_texts.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailNumberController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppbar(),
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: loginBackround(),
        child: Center(
          child: SizedBox(
            width: double.infinity,
            child: signupCard(
              Container(
                decoration: boxGradient(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5.0,
                    vertical: 10,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      MyBackButton(),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 25.0,
                          vertical: 10,
                        ),
                        child: Column(
                          children: [
                            fontGradient(
                              AppBarText(
                                text: 'Login',
                                fontSize: 24,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 10),
                            Row(
                              spacing: 5,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                PlaceHolderText(
                                  fontSize: 13,
                                  text: 'Login your account to continue!',
                                  color: Colors.black87,
                                ),
                              ],
                            ),
                            SizedBox(height: 25),
                            AuthField(
                              controller: emailNumberController,
                              hintText: 'Email or Phone Number',
                              condition: (text) {
                                return isValidText(text);
                              },
                            ),
                            SizedBox(height: 10),
                            PasswordField(
                              controller: passController,
                              hintText: 'Enter Password',
                            ),
                            SizedBox(height: 30),
                            AuthButton(text: 'Login', onClick: () {}),
                          ],
                        ),
                      ),
                      SizedBox(height: 10),
                      SupportText(
                        firstText: "Didn't have an account?",
                        lastText: 'Sign Up',
                        onClick: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SignupScreen(),
                            ),
                          );
                        },
                      ),
                      SizedBox(height: 15),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

bool isValidText(String text) {
  // If text contains digits (numbers)
  if (RegExp(r'\d').hasMatch(text)) {
    // It must have exactly 10 characters
    return text.length == 10;
  } else {
    // Otherwise, it must end with "@gmail.com"
    return text.endsWith('@gmail.com');
  }
}

BoxDecoration loginBackround() {
  return const BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0xFFa1c4fd), // Left Blue (top-left)
        Colors.white, // Mid White
        Color(0xFFa1c4fd), // Right Blue
        Colors.white, // Bottom Half White
      ],
      stops: [0.0, 0.3, 0.5, 1.0], // First 60% top gradient, rest white
    ),
  );
}

BoxDecoration boxGradient() {
  return BoxDecoration(
    gradient: LinearGradient(
      colors: [Colors.white.withOpacity(0.9), Colors.white.withOpacity(0.9)],
      begin: AlignmentGeometry.topRight,
      end: AlignmentGeometry.bottomLeft,
    ),
    borderRadius: BorderRadius.circular(10),
  );
}

ShaderMask fontGradient(Widget child) {
  return ShaderMask(
    shaderCallback: (bounds) => const LinearGradient(
      colors: [Color(0xff2c6be8), Color.fromARGB(255, 108, 154, 244)],
    ).createShader(bounds),
    child: child,
  );
}

Card signupCard(Widget child) {
  return Card(
    color: const Color.fromARGB(154, 255, 255, 255),
    elevation: 0.1,
    margin: EdgeInsets.symmetric(horizontal: 20),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadiusGeometry.circular(10),
    ),
    child: child,
  );
}
