import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:accident_detection/core/services/accident_detector.dart';
import 'package:accident_detection/core/services/hive_provider.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HomeScreen extends StatefulWidget {
  final AccidentDetectorService detector;

  const HomeScreen({super.key, required this.detector});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isMonitoring = false;

  void start() {
    widget.detector.startMonitoring();
    setState(() => isMonitoring = true);
  }

  void stop() {
    widget.detector.stopMonitoring();
    setState(() => isMonitoring = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ValueListenableBuilder(
        valueListenable: HiveProvider.accidentBox.listenable(),
        builder: (context, box, _) {
          final accidents = box.values.toList();
          final last = accidents.isNotEmpty ? accidents.last : null;

          return Padding(
            padding:  EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isMonitoring ? "Monitoring Active" : "Monitoring Stopped",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: isMonitoring ? Colors.green : Colors.red,
                  ),
                ),
                Gap(25),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: start,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          padding:  EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: Text(
                          "Start",
                          style: GoogleFonts.poppins(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    Gap(10),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: stop,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          padding: EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: Text(
                          "Stop",
                          style: GoogleFonts.poppins(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Gap(70),
                Text(
                  "Last Accident",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Gap(20),
                Expanded(
                  child: Column(
                    children : [ last == null
                        ? Text(
                      "No accidents yet",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    )
                        : Container(
                      width: double.infinity,
                      padding:  EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withValues(),
                            blurRadius: 5,
                            spreadRadius: 1,
                          )
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Time",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            last.formattedTime,
                            style: GoogleFonts.poppins(),
                          ),
                          Gap(10),
                          Text(
                            "Location",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            "Latitude: ${last.lat}",
                            style: GoogleFonts.poppins(),
                          ),
                          Text(
                            "Longitude: ${last.lng}",
                            style: GoogleFonts.poppins(),
                          ),
                        ],
                      ),
                    ),
            ]
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}