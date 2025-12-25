import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:quizapp/services/auth.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const FlutterLogo(size: 120),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                LoginButton(
                  color: Colors.deepPurple,
                  icon: LucideIcons.asterisk300,
                  loginMethod: AuthService().signInAnonymously,
                  text: 'Sign in anonymously',
                ),
                LoginButton(
                  color: Colors.blue,
                  icon: LucideIcons.ampersands300,
                  loginMethod: AuthService().signInWithGoogle,
                  text: 'Sign in with Google',
                ),
                FutureBuilder(
                  future: SignInWithApple.isAvailable(),
                  builder: (context, snapshot) {
                    if (snapshot.hasData && snapshot.data == true) {
                      return LoginButton(
                        color: Colors.black,
                        icon: LucideIcons.apple,
                        loginMethod: AuthService().signInWithApple,
                        text: 'Sign in with Apple',
                      );
                    } else {
                      return const SizedBox.shrink();
                    }
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class LoginButton extends StatelessWidget {
  final Color color;
  final IconData icon;
  final Function loginMethod;
  final String text;

  const LoginButton({
    super.key,
    required this.color,
    required this.icon,
    required this.loginMethod,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(backgroundColor: color),
      onPressed: () => loginMethod(),
      icon: Icon(icon),
      label: Text(text),
    );
  }
}
