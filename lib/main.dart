import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Deposit Approval Flow UI',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        // เปิดใช้งานเมื่อเพิ่ม google_fonts ใน pubspec.yaml
        // textTheme: GoogleFonts.promptTextTheme(),
        fontFamily: 'sans-serif',
      ),
      home: const HomeScreen(),
    );
  }
}