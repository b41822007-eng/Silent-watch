import 'package:flutter/material.dart';
import 'ui/splash.dart';

void main() {
  runApp(const SilentWatchApp());
}

class SilentWatchApp extends StatelessWidget {
  const SilentWatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SilentWatch',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const SplashScreen(),
    );
  }
}
