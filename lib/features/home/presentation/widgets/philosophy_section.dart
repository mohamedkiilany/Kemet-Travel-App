import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class PhilosophySection extends StatelessWidget {
  const PhilosophySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(
            'https://media.base44.com/images/public/6a0213d0cf660b1c8ce5fc58/a3713b3ae_generated_77c4fe42.png',
          ),
          fit: BoxFit.cover,
          opacity: 0.3,
        ),
      ),

      child: Container(
        color: const Color.fromARGB(137, 0, 0, 0),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 56),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('OUR PHILOSOPHY', style: AppTextStyles.eyebrow),
            const SizedBox(height: 16),
            RichText(
              text: TextSpan(
                style: AppTextStyles.statementTitle,
                children: [
                  const TextSpan(text: 'NOT TOURS.\n'),
                  TextSpan(
                    text: 'PASSAGES ',
                    style: AppTextStyles.statementTitle.copyWith(
                      color: AppColors.gold,
                    ),
                  ),
                  const TextSpan(text: 'THROUGH\nTIME.'),
                ],
              ),
            ),
            const SizedBox(height: 28),
            Text(
              'Kemet is not a travel agency. We are custodians of a 5,000-year '
              'narrative, architects of encounters between the modern soul and '
              'ancient stone.',
              style: AppTextStyles.body,
            ),
            const SizedBox(height: 16),
            Text(
              "Each expedition is meticulously curated—limited to small groups "
              "of discerning travelers who seek not just to see, but to "
              "understand. We don't rush through monuments. We dwell in their "
              "silence.",
              style: AppTextStyles.body,
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Container(width: 24, height: 1, color: AppColors.divider),
                const SizedBox(width: 12),
                Text('EST. 2024 · CAIRO', style: AppTextStyles.footerHeading),
              ],
            ),
            const SizedBox(height: 48),
            // Stats — 2x2 grid on mobile (site shows 4-across on desktop)
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 32,
              crossAxisSpacing: 16,
              childAspectRatio: 1.6,
              children: const [
                _StatItem(value: '5000+', label: 'YEARS OF HISTORY'),
                _StatItem(value: '12', label: 'CURATED EXPEDITIONS'),
                _StatItem(value: '8', label: 'MAXIMUM GROUP SIZE'),
                _StatItem(value: '100%', label: 'CULTURAL IMMERSION'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;

  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: AppTextStyles.statNumber),
        const SizedBox(height: 6),
        Text(label, style: AppTextStyles.statLabel),
      ],
    );
  }
}
