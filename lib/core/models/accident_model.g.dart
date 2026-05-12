// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'accident_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AccidentModelAdapter extends TypeAdapter<AccidentModel> {
  @override
  final int typeId = 0;

  @override
  AccidentModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AccidentModel(
      time: fields[0] as String,
      lat: fields[1] as double,
      lng: fields[2] as double,
    );
  }

  @override
  void write(BinaryWriter writer, AccidentModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.time)
      ..writeByte(1)
      ..write(obj.lat)
      ..writeByte(2)
      ..write(obj.lng);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccidentModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
