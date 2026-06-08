import 'dart:async';
import 'dart:math';
import 'package:accident_detection/core/services/hive_provider.dart';
import 'package:geolocator/geolocator.dart';
import 'package:sensors_plus/sensors_plus.dart';
import '../models/accident_model.dart';

class AccidentDetectorService {
  static const double accelThreshold = 12.0;
  static const double gyroThreshold = 2.0;
  static const int fusionWindowMs = 700;
  static const int cooldownMs = 5000;

  StreamSubscription<UserAccelerometerEvent>? accelSub;
  StreamSubscription<GyroscopeEvent>? gyroSub;

  DateTime? lastAccelSpike;
  DateTime? lastAccidentTime;

  bool isMonitoring = false;

  Position? lastKnownPosition;

  bool get monitoring => isMonitoring;

  void startMonitoring() {
    if (isMonitoring) return;
    isMonitoring = true;
    accelSub = userAccelerometerEventStream().listen(onAccelerometerEvent);
    gyroSub = gyroscopeEventStream().listen(onGyroscopeEvent);
  }

  void stopMonitoring() {
    accelSub?.cancel();
    gyroSub?.cancel();
    accelSub = null;
    gyroSub = null;
    lastAccelSpike = null;
    lastAccidentTime = null;
    isMonitoring = false;
  }

  void onAccelerometerEvent(UserAccelerometerEvent event) {
    final mag = sqrt(event.x * event.x + event.y * event.y + event.z * event.z);

    if (mag > accelThreshold) {
      lastAccelSpike = DateTime.now();
    }
  }

  void onGyroscopeEvent(GyroscopeEvent event) {
    final mag = sqrt(event.x * event.x + event.y * event.y + event.z * event.z);
    if (lastAccelSpike == null) return;
    final now = DateTime.now();
    final gap = now.difference(lastAccelSpike!).inMilliseconds;
    if (mag > gyroThreshold && gap <= fusionWindowMs) {
      lastAccelSpike = null;
      handleAccident(now);
    }
  }

  Future<void> handleAccident(DateTime detectedAt) async {
    if (lastAccidentTime != null) {
      final diff = detectedAt.difference(lastAccidentTime!).inMilliseconds;

      if (diff < cooldownMs) return;
    }

    lastAccidentTime = detectedAt;

    final position = await getLocation();

    final accident = AccidentModel(
      time: detectedAt.toIso8601String(),
      lat: position?.latitude ?? 0.0,
      lng: position?.longitude ?? 0.0,
    );

    await HiveProvider.cacheAccident(
      DateTime.now().millisecondsSinceEpoch.toString(),
      accident,
    );
  }

  Future<Position?> getLocation() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return lastKnownPosition;
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      );

      lastKnownPosition = position;
      return position;
    } catch (e) {
      return lastKnownPosition ?? await Geolocator.getLastKnownPosition();
    }
  }
}