// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_adapters.dart';

// **************************************************************************
// AdaptersGenerator
// **************************************************************************

class CachedGameAdapter extends TypeAdapter<CachedGame> {
  @override
  final typeId = 0;

  @override
  CachedGame read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    dynamic field0, field1, field2, field3, field4, field5, field6;
    for (var i = 0; i < numOfFields; i++) {
      switch (reader.readByte()) {
        case 0:
          field0 = reader.read();
        case 1:
          field1 = reader.read();
        case 2:
          field2 = reader.read();
        case 3:
          field3 = reader.read();
        case 4:
          field4 = reader.read();
        case 5:
          field5 = reader.read();
        case 6:
          field6 = reader.read();
        default:
          reader.read();
      }
    }
    return CachedGame(
      id: field0 as String,
      username: field1 as String,
      white: field2 as String,
      black: field3 as String,
      winner: field4 as String,
      createdAt: (field6 as num).toInt(),
      pgn: field5 as String,
    );
  }

  @override
  void write(BinaryWriter writer, CachedGame obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.username)
      ..writeByte(2)
      ..write(obj.white)
      ..writeByte(3)
      ..write(obj.black)
      ..writeByte(4)
      ..write(obj.winner)
      ..writeByte(5)
      ..write(obj.pgn)
      ..writeByte(6)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CachedGameAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
