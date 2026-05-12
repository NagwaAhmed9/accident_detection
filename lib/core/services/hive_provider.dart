import 'package:hive_flutter/hive_flutter.dart';
import '../models/accident_model.dart';

class HiveProvider {
  static late Box<AccidentModel> accidentBox;

  static Future<void> init() async {
    await Hive.initFlutter();

    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(AccidentModelAdapter());
    }

    accidentBox = await Hive.openBox<AccidentModel>('accidents');
  }

  static Future<void> cacheAccident(String key, AccidentModel accident) async {
    await accidentBox.put(key, accident);
  }

  static AccidentModel? getAccident(String key) {
    return accidentBox.get(key);
  }
}