import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.backgroundBlack,
      padding: const EdgeInsets.fromLTRB(24, 40, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('KEMET', style: AppTextStyles.logo),
          const SizedBox(height: 14),
          Text(
            "A curatorship of civilization. We don't sell tours — "
            "we architect journeys through the eternal.",
            style: AppTextStyles.body.copyWith(fontSize: 13),
          ),
          const SizedBox(height: 32),
          Text('NAVIGATE', style: AppTextStyles.footerHeading),
          const SizedBox(height: 12),
          Text('Expeditions', style: AppTextStyles.footerLink),
          const SizedBox(height: 8),
          Text('About Kemet', style: AppTextStyles.footerLink),
          const SizedBox(height: 8),
          Text('Contact', style: AppTextStyles.footerLink),
          const SizedBox(height: 32),
          Text('CORRESPONDENCE', style: AppTextStyles.footerHeading),
          const SizedBox(height: 12),
          Text('inquiries@kemet-travel.com', style: AppTextStyles.footerLink),
          const SizedBox(height: 8),
          Text('Cairo, Egypt', style: AppTextStyles.footerLink),
          const SizedBox(height: 32),
          Divider(color: AppColors.divider),
          const SizedBox(height: 16),
          Text('© 2026 KEMET TRAVEL. ALL RIGHTS RESERVED.',
              style: AppTextStyles.footerHeading.copyWith(fontSize: 9)),
          const SizedBox(height: 12),
          Text('"The past is never dead. It\'s not even past."',
              style: AppTextStyles.footerQuote),
        ],
      ),
    );
  }
}