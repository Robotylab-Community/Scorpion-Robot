import 'dart:async';

import 'package:flutter/material.dart';

class MockRobotSimulator extends ChangeNotifier {
  MockRobotSimulator() {
    _timer = Timer.periodic(const Duration(seconds: 2), (_) => _advance());
  }

  late final Timer _timer;
  int _step = 0;
  bool _isRunning = true;
  Offset _position = const Offset(0.68, 0.39);

  Offset get position => _position;
  bool get isRunning => _isRunning;
  double get batteryLevel => 0.84;
  double get speed => _isRunning ? 0.42 : 0;
  double get distance => 12.8 + _step * 0.1;

  void toggleRunning() {
    _isRunning = !_isRunning;
    notifyListeners();
  }

  void move(Offset direction) {
    _position = Offset(
      (_position.dx + direction.dx * 0.04).clamp(0.05, 0.95),
      (_position.dy + direction.dy * 0.04).clamp(0.05, 0.95),
    );
    notifyListeners();
  }

  void _advance() {
    if (!_isRunning) return;
    _step++;
    _position = Offset(
      (_position.dx + (_step.isEven ? 0.012 : -0.008)).clamp(0.05, 0.95),
      (_position.dy + (_step.isEven ? -0.009 : 0.006)).clamp(0.05, 0.95),
    );
    notifyListeners();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }
}
