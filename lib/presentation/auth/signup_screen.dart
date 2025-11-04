import 'package:auth_ui_2/presentation/auth/login_screen.dart';
import 'package:auth_ui_2/presentation/components/my_appbar.dart';
import 'package:auth_ui_2/presentation/components/my_buttons.dart';
import 'package:auth_ui_2/presentation/components/my_input.dart';
import 'package:auth_ui_2/presentation/components/my_texts.dart';
import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController firstController = TextEditingController();
  final TextEditingController lastController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final TextEditingController numberController = TextEditingController();
  final TextEditingController dateController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppbar(),
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: signUpBackround(),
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
                                text: 'Sign Up',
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
                                  text: 'Create an account to continue!',
                                  color: Colors.black87,
                                ),
                              ],
                            ),
                            SizedBox(height: 25),
                            AuthField(
                              controller: firstController,
                              hintText: 'First Name',
                              condition: (text) {
                                return text.isNotEmpty;
                              },
                            ),
                            SizedBox(height: 10),
                            AuthField(
                              controller: lastController,
                              hintText: 'Last Name',
                              condition: (text) {
                                return text.isNotEmpty;
                              },
                            ),
                            SizedBox(height: 10),
                            AuthField(
                              controller: emailController,
                              hintText: 'Email Address',
                              condition: (text) {
                                return text.endsWith("@gmail.com");
                              },
                            ),
                            SizedBox(height: 10),
                            EndIconInputField(
                              controller: dateController,
                              hintText: 'Select DOB',
                              onRead: true,
                              onEndIconClick: () async {
                                DateTime? picked = await showDatePicker(
                                  context: context,
                                  initialDate: DateTime.now(),
                                  firstDate: DateTime(1950),
                                  lastDate: DateTime.now(),
                                );
                                return picked != null
                                    ? '${picked.day}/${picked.month}/${picked.year}'
                                    : ''; // 👈 returned string
                              },
                            ),
                            SizedBox(height: 10),
                            AuthField(
                              controller: numberController,
                              hintText: 'Mobile Number',
                              digitOnly: true,
                              condition: (text) {
                                return text.length == 10;
                              },
                            ),
                            SizedBox(height: 10),
                            PasswordField(
                              controller: passController,
                              hintText: 'Create Password',
                            ),
                            SizedBox(height: 30),
                            AuthButton(text: 'Register', onClick: () {}),
                          ],
                        ),
                      ),
                      SizedBox(height: 10),
                      SupportText(
                        firstText: 'Already have an account?',
                        lastText: 'Login',
                        onClick: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginScreen(),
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

BoxDecoration signUpBackround() {
  return const BoxDecoration(
    gradient: LinearGradient(
      colors: [Color(0xff96e6a1), Color(0xFFa1c4fd)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  );
}

BoxDecoration boxGradient() {
  return BoxDecoration(
    gradient: LinearGradient(
      colors: [Colors.white.withOpacity(0.9), Colors.white.withOpacity(0.2)],
      begin: AlignmentGeometry.topRight,
      end: AlignmentGeometry.bottomLeft,
    ),
    borderRadius: BorderRadius.circular(10),
  );
}

class MyBackButton extends StatelessWidget {
  const MyBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new),
        ),
      ],
    );
  }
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

class SupportText extends StatelessWidget {
  const SupportText({
    super.key,
    required this.firstText,
    required this.lastText,
    required this.onClick,
  });
  final String firstText;
  final String lastText;
  final VoidCallback onClick;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 5,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        PlaceHolderText(fontSize: 13, text: firstText, color: Colors.black87),
        InkWell(
          onTap: () => onClick(),
          child: AppBarText(
            fontSize: 14,
            text: lastText,
            color: Color(0xff2c6be8),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
