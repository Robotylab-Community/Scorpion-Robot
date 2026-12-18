import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/custom_panel.dart';

class BottomControlBar extends StatelessWidget {
  const BottomControlBar({
    required this.isRunning,
    required this.onToggleRunning,
    required this.onMove,
    super.key,
  });

  final bool isRunning;
  final VoidCallback onToggleRunning;
  final ValueChanged<Offset> onMove;

  @override
  Widget build(BuildContext context) {
    return CustomPanel(
      title: 'Robot kontrolleri',
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 440;
          final joystick = Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _DirectionButton(
                icon: Icons.arrow_back,
                onPressed: () => onMove(const Offset(-1, 0)),
              ),
              const SizedBox(width: 6),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _DirectionButton(
                    icon: Icons.arrow_upward,
                    onPressed: () => onMove(const Offset(0, -1)),
                  ),
                  const SizedBox(height: 6),
                  _DirectionButton(
                    icon: Icons.arrow_downward,
                    onPressed: () => onMove(const Offset(0, 1)),
                  ),
                ],
              ),
              const SizedBox(width: 6),
              _DirectionButton(
                icon: Icons.arrow_forward,
                onPressed: () => onMove(const Offset(1, 0)),
              ),
            ],
          );
          final actions = Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              OutlinedButton.icon(
                onPressed: onToggleRunning,
                icon: Icon(
                  isRunning ? Icons.pause : Icons.play_arrow,
                  size: 17,
                ),
                label: Text(isRunning ? 'DURAKLAT' : 'DEVAM ET'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.cyan,
                  side: const BorderSide(color: AppColors.border),
                  textStyle: const TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.4,
                  ),
                ),
              ),
              FilledButton.icon(
                onPressed: isRunning ? onToggleRunning : null,
                icon: const Icon(Icons.stop, size: 17),
                label: const Text('ACİL DURDUR'),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.red,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: AppColors.panelRaised,
                  disabledForegroundColor: AppColors.muted,
                  textStyle: const TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.4,
                  ),
                ),
              ),
            ],
          );

          if (compact) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(child: joystick),
                const SizedBox(height: 14),
                actions,
              ],
            );
          }
          return Row(
            children: [
              joystick,
              const Spacer(),
              actions,
            ],
          );
        },
      ),
    );
  }
}

class _DirectionButton extends StatelessWidget {
  const _DirectionButton({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 38,
      height: 38,
      child: IconButton.filledTonal(
        onPressed: onPressed,
        icon: Icon(icon, size: 17),
        style: IconButton.styleFrom(
          foregroundColor: AppColors.cyan,
          backgroundColor: AppColors.panelRaised,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: const BorderSide(color: AppColors.border),
          ),
        ),
      ),
    );
  }
}
