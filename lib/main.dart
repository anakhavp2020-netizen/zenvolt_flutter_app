import 'package:flutter/material.dart';
import 'package:zenvolt_flutter_app/screens/splash_screen.dart';

void main() {
  runApp(const ZenVoltApp());
}

class ZenVoltApp extends StatelessWidget {
  const ZenVoltApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ZenVolt',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF5F2E8),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFF5C842),
          brightness: Brightness.light,
        ),
      ),

      home: const ZenVoltSplashScreen(),
    );
  }
}
