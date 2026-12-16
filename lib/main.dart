import 'package:flutter/material.dart';
import 'screens/welcome_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SangConnectApp());
}

class SangConnectApp extends StatelessWidget {
  const SangConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "SANG' CONNECT BURUNDI",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFC62828)),
        useMaterial3: true,
      ),
      home: const WelcomeScreen(),
    );
  }
}
