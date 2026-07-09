import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'journey_card.dart';

class SignatureJourneysSection extends StatelessWidget {
  const SignatureJourneysSection({super.key});

  static const _journeys = [
    (
      image: 'https://media.base44.com/images/public/6a0213d0cf660b1c8ce5fc58/cc6f87eb3_generated_b6fc5363.png',
      title: 'THE LUXOR CHRONICLE',
      subtitle: 'Walk among the pillars of eternity',
    ),
    (
      image: 'https://media.base44.com/images/public/6a0213d0cf660b1c8ce5fc58/d40c9f4e9_generated_02924ff2.png',
      title: 'NILE PASSAGE',
      subtitle: 'Where civilization was born',
    ),
    (
      image: 'https://media.base44.com/images/public/6a0213d0cf660b1c8ce5fc58/778d47779_generated_9fb5cd2c.png',
      title: 'ABU SIMBEL',
      subtitle: 'Monuments carved from mountains',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.backgroundBlack,
      padding: const EdgeInsets.only(top: 56, bottom: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('FEATURED', style: AppTextStyles.eyebrow),
                const SizedBox(height: 12),
                Text('SIGNATURE JOURNEYS', style: AppTextStyles.sectionTitle),
              ],
            ),
          ),
          const SizedBox(height: 28),
          SizedBox(
            height: 350,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: _journeys.length,
              separatorBuilder: (_, __) => const SizedBox(width: 16),
              itemBuilder: (context, index) {
                final journey = _journeys[index];
                return SizedBox(
                  width: 250,
                  child: JourneyCard(
                    imageUrl: journey.image,
                    title: journey.title,
                    subtitle: journey.subtitle,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}