import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/custom_panel.dart';
import '../../../mock/mock_data.dart';

class AudioLogsPanel extends StatelessWidget {
  const AudioLogsPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPanel(
      title: 'Ses ve olay logları',
      trailing: const Icon(Icons.graphic_eq, color: AppColors.cyan, size: 17),
      child: Column(
        children: [
          for (final entry in mockAudioLogs)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _LogRow(entry: entry),
            ),
        ],
      ),
    );
  }
}

class _LogRow extends StatelessWidget {
  const _LogRow({required this.entry});

  final AudioLogEntry entry;

  @override
  Widget build(BuildContext context) {
    final color = switch (entry.type) {
      AudioLogType.info => AppColors.cyan,
      AudioLogType.warning => AppColors.amber,
      AudioLogType.alert => AppColors.green,
    };

    return Row(
      children: [
        Icon(Icons.circle, color: color, size: 7),
        const SizedBox(width: 9),
        Text(
          entry.time,
          style: const TextStyle(
            color: AppColors.muted,
            fontSize: 9,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            entry.message,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: AppColors.text, fontSize: 10),
          ),
        ),
      ],
    );
  }
}
