import 'package:accident_detection/core/models/accident_model.dart';
import 'package:accident_detection/core/services/hive_provider.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ValueListenableBuilder(
        valueListenable: HiveProvider.accidentBox.listenable(),
        builder: (context, box, _) {
          final accidents = box.values.toList().cast<AccidentModel>();
          if (accidents.isEmpty) {
            return  Center(
              child: Text("No accidents recorded"),
            );
          }
          return ListView.builder(
            itemCount: accidents.length,
            itemBuilder: (context, idx) {
              final accident = accidents[idx];
              return Card(
                color: Colors.grey[100],
                margin:  EdgeInsets.all(10),
                child: ListTile(
                  leading: Icon(Icons.warning, color: Colors.red),
                  title: Text("Time: ${accident.formattedTime}"),
                  subtitle: Text(
                    "Latitude: ${accident.lat}\nLongitude: ${accident.lng}",
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}