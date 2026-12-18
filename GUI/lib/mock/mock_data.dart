import 'package:flutter/material.dart';

class FaceRecord {
  const FaceRecord({
    required this.name,
    required this.role,
    required this.initials,
    required this.color,
  });

  final String name;
  final String role;
  final String initials;
  final Color color;
}

class AudioLogEntry {
  const AudioLogEntry({
    required this.time,
    required this.message,
    required this.type,
  });

  final String time;
  final String message;
  final AudioLogType type;
}

enum AudioLogType { info, warning, alert }

const mockFaces = <FaceRecord>[
  FaceRecord(
    name: 'Alex Morgan',
    role: 'Yetkili personel',
    initials: 'AM',
    color: Color(0xFF328BFF),
  ),
  FaceRecord(
    name: 'Sam Rivera',
    role: 'Güvenlik ekibi',
    initials: 'SR',
    color: Color(0xFF8D78FF),
  ),
  FaceRecord(
    name: 'Jordan Lee',
    role: 'Misafir',
    initials: 'JL',
    color: Color(0xFFFF9B62),
  ),
];

const mockAudioLogs = <AudioLogEntry>[
  AudioLogEntry(
    time: '14:32:08',
    message: 'Sesli komut algılandı: "devam et"',
    type: AudioLogType.info,
  ),
  AudioLogEntry(
    time: '14:31:42',
    message: 'Hareket sensörü: koridor B',
    type: AudioLogType.warning,
  ),
  AudioLogEntry(
    time: '14:30:16',
    message: 'Hedef kişi doğrulandı',
    type: AudioLogType.alert,
  ),
];

const mockTrajectory = <Offset>[
  Offset(0.12, 0.76),
  Offset(0.24, 0.68),
  Offset(0.34, 0.72),
  Offset(0.44, 0.55),
  Offset(0.57, 0.58),
  Offset(0.68, 0.39),
  Offset(0.82, 0.31),
];
