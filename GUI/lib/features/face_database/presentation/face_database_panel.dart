import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/custom_panel.dart';
import '../../../mock/mock_data.dart';

class FaceDatabasePanel extends StatelessWidget {
  const FaceDatabasePanel({
    required this.selectedName,
    required this.onSelect,
    super.key,
  });

  final String? selectedName;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    return CustomPanel(
      title: 'Yüz veritabanı',
      trailing: Text(
        '${mockFaces.length} KAYIT',
        style: const TextStyle(
          color: AppColors.muted,
          fontSize: 9,
          letterSpacing: 0.8,
        ),
      ),
      child: Column(
        children: [
          for (final face in mockFaces)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _FaceTile(
                face: face,
                isSelected: face.name == selectedName,
                onTap: () => onSelect(face.name),
              ),
            ),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add, size: 16),
              label: const Text('YENİ HEDEF EKLE'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.cyan,
                side: const BorderSide(color: AppColors.border),
                textStyle: const TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.6,
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FaceTile extends StatelessWidget {
  const _FaceTile({
    required this.face,
    required this.isSelected,
    required this.onTap,
  });

  final FaceRecord face;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? AppColors.panelRaised : Colors.transparent,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isSelected ? AppColors.cyan : AppColors.border,
            ),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 17,
                backgroundColor: face.color.withValues(alpha: 0.2),
                child: Text(
                  face.initials,
                  style: TextStyle(
                    color: face.color,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      face.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.text,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      face.role,
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 9,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                isSelected ? Icons.check_circle : Icons.chevron_right,
                color: isSelected ? AppColors.cyan : AppColors.muted,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
