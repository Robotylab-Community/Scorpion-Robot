import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/custom_panel.dart';
import '../../../mock/mock_simulators.dart';

class TelemetryPanel extends StatelessWidget {
  const TelemetryPanel({required this.simulator, super.key});

  final MockRobotSimulator simulator;

  @override
  Widget build(BuildContext context) {
    return CustomPanel(
      title: 'Durum ve telemetri',
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _Metric(
                  label: 'BATARYA',
                  value: '${(simulator.batteryLevel * 100).round()}%',
                  icon: Icons.battery_5_bar,
                  color: AppColors.green,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _Metric(
                  label: 'HIZ',
                  value: '${simulator.speed.toStringAsFixed(2)} m/s',
                  icon: Icons.speed,
                  color: AppColors.cyan,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _Metric(
                  label: 'MESAFE',
                  value: '${simulator.distance.toStringAsFixed(1)} m',
                  icon: Icons.route,
                  color: AppColors.blue,
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: _Metric(
                  label: 'SİNYAL',
                  value: 'GÜÇLÜ',
                  icon: Icons.wifi,
                  color: AppColors.green,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: AppColors.panelRaised,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 19),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: AppColors.muted,
                    fontSize: 8,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    color: AppColors.text,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
