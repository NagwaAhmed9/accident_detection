import 'package:accident_detection/features/history/history_screen.dart';
import 'package:accident_detection/features/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:accident_detection/core/services/accident_detector.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIdx = 0;
  bool isMonitoring = false;

  final AccidentDetectorService detector = AccidentDetectorService();

  void start() {
    detector.startMonitoring();
    setState(() => isMonitoring = true);
  }

  void stop() {
    detector.stopMonitoring();
    setState(() => isMonitoring = false);
  }

  @override
  void dispose() {
    detector.stopMonitoring();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "Accident Detector",
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: IndexedStack(
        index: currentIdx,
        children: [
          HomeScreen(
            detector: detector,
            isMonitoring: isMonitoring,
            onStart: start,
            onStop: stop,
          ),
          HistoryScreen(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        currentIndex: currentIdx,
        onTap: (idx) {
          setState(() {
            currentIdx = idx;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: "History",
          ),
        ],
      ),
    );
  }
}