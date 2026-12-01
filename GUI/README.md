# Scorpion Robot

Flutter tabanlı robot kontrol paneli. Şu an harita, kamera, telemetri ve log
verileri arayüzü geliştirmek için yerel mock veriler ve simülatör üzerinden
sağlanır.

## Kaynak yapısı

```text
lib/
├── main.dart
├── core/
│   ├── constants/app_colors.dart
│   └── widgets/custom_panel.dart
├── mock/
│   ├── mock_data.dart
│   └── mock_simulators.dart
└── features/
    ├── dashboard/presentation/dashboard_screen.dart
    ├── map/presentation/map_panel.dart
    ├── vision/presentation/vision_panel.dart
    ├── face_database/presentation/face_database_panel.dart
    ├── telemetry/presentation/telemetry_panel.dart
    ├── audio_logs/presentation/audio_logs_panel.dart
    └── controls/presentation/bottom_control_bar.dart
```

Projeyi çalıştırmak için `flutter run`, testleri çalıştırmak için
`flutter test` komutunu kullanın.
