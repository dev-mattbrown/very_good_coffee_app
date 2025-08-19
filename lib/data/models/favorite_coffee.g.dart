// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_coffee.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class FavoriteCoffeeAdapter extends TypeAdapter<FavoriteCoffee> {
  @override
  final int typeId = 0;

  @override
  FavoriteCoffee read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return FavoriteCoffee(
      id: fields[0] as String,
      remoteUrl: fields[1] as String,
      localPath: fields[2] as String,
      savedAt: fields[3] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, FavoriteCoffee obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.remoteUrl)
      ..writeByte(2)
      ..write(obj.localPath)
      ..writeByte(3)
      ..write(obj.savedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FavoriteCoffeeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
