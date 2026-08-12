import 'package:flutter/material.dart';
import 'screens/main_wrapper.dart'; // Mantemos o wrapper do menu inferior

void main() {
  runApp(const HipertenGestApp());
}

class HipertenGestApp extends StatelessWidget {
  const HipertenGestApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HipertenGest',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE91E63),
          brightness: Brightness.light,
        ),
      ),
      home: const MainWrapper(),
    );
  }
}
