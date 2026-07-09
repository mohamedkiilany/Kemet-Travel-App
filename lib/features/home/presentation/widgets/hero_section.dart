import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onDiscoverTap;

  const HeroSection({super.key, required this.onDiscoverTap});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return SizedBox(
      height: screenHeight,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background image — replace this asset with your own pyramid photo,
          // e.g. Image.asset('assets/images/hero_pyramid.jpg')
          Image.network(
            'https://media.base44.com/images/public/6a0213d0cf660b1c8ce5fc58/c82c92cb9_generated_79cb149a.png',
            fit: BoxFit.cover,
          ),
          // Dark gradient so text stays readable, matching the site's scrim
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.backgroundDark,
                  Color(0x990B0F14),
                  AppColors.backgroundBlack,
                ],
                stops: [0.0, 0.45, 1.0],
              ),
            ),
          ),
          // Content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'A CURATORSHIP OF CIVILIZATION',
                    style: AppTextStyles.eyebrow,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'KEMET',
                    style: AppTextStyles.heroTitle,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Where every expedition is a masterpiece\nof time and stone',
                    style: AppTextStyles.taglineItalic,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: onDiscoverTap,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.gold,
                      foregroundColor: AppColors.backgroundBlack,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 16,
                      ),
                      elevation: 0,
                    ),
                    child: Text('DISCOVER EXPEDITIONS', style: AppTextStyles.buttonLabel),
                  ),
                ],
              ),
            ),
          ),
          // Scroll hint
          Positioned(
            bottom: 24,
            left: 0,
            right: 0,
            child: Column(
              children: [
                Text('SCROLL', style: AppTextStyles.navLink.copyWith(fontSize: 10)),
                const SizedBox(height: 6),
                const Icon(Icons.arrow_downward, size: 14, color: AppColors.textSecondary),
              ],
            ),
          ),
        ],
      ),
    );
  }
}