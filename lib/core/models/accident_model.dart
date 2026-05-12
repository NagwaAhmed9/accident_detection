import 'package:hive/hive.dart';
import 'package:intl/intl.dart';

part 'accident_model.g.dart';

@HiveType(typeId: 0)
class AccidentModel {
  @HiveField(0)
  final String time;

  @HiveField(1)
  final double lat;

  @HiveField(2)
  final double lng;

  AccidentModel({
    required this.time,
    required this.lat,
    required this.lng,
  });
  String get formattedTime {
    return DateFormat('dd-MM-yyyy hh:mm a')
        .format(DateTime.parse(time));
  }
}