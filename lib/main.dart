import 'package:flutter/material.dart';
import 'views/onboarding_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Court Booking',
      home: const OnBoardingPage(),
    );
  }
}

