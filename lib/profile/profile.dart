import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:quizapp/routes.dart';
import 'package:quizapp/services/auth.dart';
import 'package:quizapp/services/models.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final report = Provider.of<Report>(context);
    final user = AuthService().user;

    if (user == null) {
      return const Scaffold(body: Center(child: Text('No user logged in')));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
          child: Column(
            mainAxisAlignment: .spaceBetween,
            crossAxisAlignment: .center,

            children: [
              UserInfo(user: user),

              UserReport(report: report),

              ElevatedButton.icon(
                onPressed: () async {
                  await AuthService().signOut();
                  if (context.mounted) {
                    Navigator.of(context).pushNamedAndRemoveUntil(
                      RoutesNames.login,
                      (route) => false,
                    );
                  }
                },
                icon: const Icon(LucideIcons.logOut400),
                label: const Text('Sign Out'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class UserInfo extends StatelessWidget {
  final User user;
  const UserInfo({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.all(Radius.circular(16.0)),
          child: Image(
            image: NetworkImage(
              user.photoURL != null
                  ? user.photoURL!
                  : 'https://www.gravatar.com/avatar/placeholder',
            ),
          ),
        ),
        Text(user.displayName ?? 'Anonymous'),
        Text(user.email ?? 'No email provided'),
      ],
    );
  }
}

class UserReport extends StatelessWidget {
  final Report report;
  const UserReport({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '${report.total}',
          style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
        ),
        Text('Total quizzes completed'),
      ],
    );
  }
}
