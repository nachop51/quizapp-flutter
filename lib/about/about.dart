import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: TextButtonTheme(
          data: Theme.of(context).textButtonTheme,
          child: Text('This is the about screen'),
        ),
      ),
    );
  }
}
