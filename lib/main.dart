import 'package:challenge_figma/screens/login_screen.dart';
import 'package:challenge_figma/screens/stats_screen.dart';
import 'package:flutter/material.dart';
import 'screens/explore_screen.dart';
import 'screens/home_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,  
      home: const LoginScreen(),
      initialRoute: '/',
      routes: {
        '/home': (context) => const HomeScreen(),
        '/explore': (context) => const ExploreScreen(),
        '/stats': (context) => const StatsScreen(),
      },
    );
  }
}
