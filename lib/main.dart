import 'package:flutter/material.dart';
import 'theme.dart';
import 'screens/home_shell.dart';

void main() {
  runApp(const DwarApp());
}

class DwarApp extends StatelessWidget {
  const DwarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dwar — Demo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const HomeShell(),
    );
  }
}
