import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class ExpeditionsTeaserSection extends StatelessWidget {
  const ExpeditionsTeaserSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.backgroundBlack,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
      child: Column(
        children: [
          Text('THE ARCHIVE', style: AppTextStyles.eyebrow),
          const SizedBox(height: 12),
          Text('EXPEDITIONS', style: AppTextStyles.sectionTitle),
          const SizedBox(height: 16),
          Text(
            'Expeditions coming soon...',
            style: AppTextStyles.taglineItalic,
          ),
        ],
      ),
    );
  }
}