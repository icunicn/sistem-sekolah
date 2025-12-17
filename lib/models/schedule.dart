import 'package:hive/hive.dart';

part 'schedule.g.dart';

@HiveType(typeId: 3)
class Schedule extends HiveObject {
  @HiveField(0)
  String hari;

  @HiveField(1)
  String jamMulai;

  @HiveField(2)
  String jamSelesai;

  @HiveField(3)
  String mataPelajaran;

  @HiveField(5)
  String guruPengampu;

  // Relation to Teacher by NIP (optional for backward compatibility)
  @HiveField(6)
  String? teacherNip;

  @HiveField(4)
  String kelas;

  @HiveField(7)
  DateTime createdAt;

  Schedule({
    required this.hari,
    required this.jamMulai,
    required this.jamSelesai,
    required this.mataPelajaran,
    required this.guruPengampu,
    this.teacherNip,
    required this.kelas,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Schedule.fromMap(Map<String, dynamic> map) {
    return Schedule(
      hari: map['hari'],
      jamMulai: map['jamMulai'],
      jamSelesai: map['jamSelesai'],
      mataPelajaran: map['mataPelajaran'],
      guruPengampu: map['guruPengampu'],
      teacherNip: map['teacherNip'],
      kelas: map['kelas'],
      createdAt: map['createdAt'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'hari': hari,
      'jamMulai': jamMulai,
      'jamSelesai': jamSelesai,
      'mataPelajaran': mataPelajaran,
      'guruPengampu': guruPengampu,
      'teacherNip': teacherNip,
      'kelas': kelas,
      'createdAt': createdAt,
    };
  }
}
