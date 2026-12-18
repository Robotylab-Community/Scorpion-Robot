import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/custom_panel.dart';
import '../../../mock/mock_data.dart';

class MapPanel extends StatelessWidget {
  const MapPanel({
    required this.position,
    required this.isRunning,
    super.key,
  });

  final Offset position;
  final bool isRunning;

  @override
  Widget build(BuildContext context) {
    return CustomPanel(
      title: 'Harita ve trajektör',
      trailing: const _PanelTag(label: 'KAT 01'),
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: 1.55,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CustomPaint(
                painter: _MapPainter(position: position, isRunning: isRunning),
                child: const SizedBox.expand(),
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Row(
            children: [
              Icon(Icons.my_location, color: AppColors.cyan, size: 14),
              SizedBox(width: 6),
              Text(
                '37.7749° N   122.4194° W',
                style: TextStyle(
                  color: AppColors.muted,
                  fontSize: 10,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
              Spacer(),
              Text(
                'CANLI KONUM',
                style: TextStyle(
                  color: AppColors.cyan,
                  fontSize: 9,
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PanelTag extends StatelessWidget {
  const _PanelTag({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        color: AppColors.muted,
        fontSize: 9,
        letterSpacing: 1,
      ),
    );
  }
}

class _MapPainter extends CustomPainter {
  const _MapPainter({required this.position, required this.isRunning});

  final Offset position;
  final bool isRunning;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;

    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFF0D151C),
    );

    final gridPaint = Paint()
      ..color = AppColors.border.withValues(alpha: 0.55)
      ..strokeWidth = 1;
    for (var x = 0.0; x <= size.width; x += size.width / 10) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (var y = 0.0; y <= size.height; y += size.height / 7) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final roomPaint = Paint()
      ..color = const Color(0xFF1A2933)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.08, size.height * 0.13, size.width * 0.3,
          size.height * 0.3),
      roomPaint,
    );
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.55, size.height * 0.1, size.width * 0.34,
          size.height * 0.25),
      roomPaint,
    );
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.17, size.height * 0.62, size.width * 0.27,
          size.height * 0.26),
      roomPaint,
    );

    final path = Path();
    for (var index = 0; index < mockTrajectory.length; index++) {
      final point = Offset(
        mockTrajectory[index].dx * size.width,
        mockTrajectory[index].dy * size.height,
      );
      if (index == 0) {
        path.moveTo(point.dx, point.dy);
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = AppColors.cyan.withValues(alpha: 0.65)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round,
    );

    final robot = Offset(position.dx * size.width, position.dy * size.height);
    canvas.drawCircle(
      robot,
      13,
      Paint()..color = AppColors.cyan.withValues(alpha: 0.16),
    );
    canvas.drawCircle(
      robot,
      6,
      Paint()..color = isRunning ? AppColors.cyan : AppColors.amber,
    );
    canvas.drawCircle(
      robot,
      10,
      Paint()
        ..color = isRunning ? AppColors.cyan : AppColors.amber
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
  }

  @override
  bool shouldRepaint(covariant _MapPainter oldDelegate) =>
      oldDelegate.position != position || oldDelegate.isRunning != isRunning;
}
