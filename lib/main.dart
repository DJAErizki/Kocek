import 'package:flutter/material.dart';
import 'screens/complete_profile_screen.dart';
import 'screens/security_code_screen.dart';
import 'screens/verification_code.dart';

void main() {
  runApp(KocekApp());
}

class KocekApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kocek',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: CompleteProfileScreen(),
      routes: {
        '/security-code': (context) => SecurityCodeScreen(),
        '/verification': (context) => VerificationScreen(),
      },
    );
  }
}
