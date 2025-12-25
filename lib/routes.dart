import 'package:quizapp/about/about.dart';
import 'package:quizapp/home/home.dart';
import 'package:quizapp/login/login.dart';
import 'package:quizapp/profile/profile.dart';

abstract class RoutesNames {
  static const String home = '/';
  static const String about = '/about';
  static const String profile = '/profile';
  static const String login = '/';
}

var appRoutes = {
  RoutesNames.home: (context) => HomeScreen(),
  RoutesNames.about: (context) => const AboutScreen(),
  RoutesNames.profile: (context) => const ProfileScreen(),
};
