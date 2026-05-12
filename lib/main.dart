import 'package:accident_detection/features/main_screen/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:accident_detection/core/services/hive_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await HiveProvider.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainScreen(),
    );
  }
}