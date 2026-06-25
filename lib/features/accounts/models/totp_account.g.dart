// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'totp_account.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TOTPAccountAdapter extends TypeAdapter<TOTPAccount> {
  @override
  final int typeId = 0;

  @override
  TOTPAccount read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TOTPAccount(
      id: fields[0] as String,
      name: fields[1] as String,
      email: fields[2] as String,
      secret: fields[3] as String,
      issuer: fields[4] as String?,
      digits: fields[5] as int,
      period: fields[6] as int,
      algorithm: fields[7] as String,
      logoUrl: fields[8] as String?,
      createdAt: fields[9] as DateTime?,
      updatedAt: fields[10] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, TOTPAccount obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.email)
      ..writeByte(3)
      ..write(obj.secret)
      ..writeByte(4)
      ..write(obj.issuer)
      ..writeByte(5)
      ..write(obj.digits)
      ..writeByte(6)
      ..write(obj.period)
      ..writeByte(7)
      ..write(obj.algorithm)
      ..writeByte(8)
      ..write(obj.logoUrl)
      ..writeByte(9)
      ..write(obj.createdAt)
      ..writeByte(10)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TOTPAccountAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
