import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  final prefs = await SharedPreferences.getInstance();
  final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

  runApp(CampusVoiceApp(isLoggedIn: isLoggedIn));
}

class CampusVoiceApp extends StatelessWidget {
  final bool isLoggedIn;
  const CampusVoiceApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CampusVoice',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: isLoggedIn ? const DashboardScreen() : const LoginScreen(),
    );
  }
}
