import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:quizapp/routes.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,

      items: [
        BottomNavigationBarItem(
          icon: Icon(LucideIcons.graduationCap300),
          label: 'Topics',
        ),
        BottomNavigationBarItem(
          icon: Icon(LucideIcons.bolt300),
          label: 'About',
        ),
        BottomNavigationBarItem(
          icon: Icon(LucideIcons.circleUser300),
          label: 'Profile',
        ),
      ],
      fixedColor: Colors.deepPurple,
      onTap: (int idx) {
        switch (idx) {
          case 0:
            Navigator.pushNamed(context, RoutesNames.home);
            break;
          case 1:
            Navigator.pushNamed(context, RoutesNames.about);
            break;
          case 2:
            Navigator.pushNamed(context, RoutesNames.profile);
            break;
        }
      },
    );
  }
}
