import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Transparent nav bar that sits on top of the hero image.
/// On mobile, "EXPEDITIONS / ABOUT / CONTACT" collapse behind the menu icon
/// and the hamburger opens a drawer — only the logo + menu icon are always shown.
class KemetNavBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onMenuTap;

  const KemetNavBar({super.key, required this.onMenuTap});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      titleSpacing: 20,
      title: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text('KEMET', style: AppTextStyles.logo),
          const SizedBox(width: 8),
          Text('TRAVEL', style: AppTextStyles.logoSubtitle),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.menu, color: AppColors.textPrimary),
          onPressed: onMenuTap,
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

/// Drawer shown when the menu icon is tapped — holds the nav links that
/// live inline in the desktop version of the site.
class KemetDrawer extends StatelessWidget {
  const KemetDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.backgroundBlack,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('KEMET', style: AppTextStyles.logo),
              const SizedBox(height: 48),
              _DrawerLink(label: 'EXPEDITIONS'),
              _DrawerLink(label: 'ABOUT'),
              _DrawerLink(label: 'CONTACT'),
            ],
          ),
        ),
      ),
    );
  }
}

class _DrawerLink extends StatelessWidget {
  final String label;
  const _DrawerLink({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: InkWell(
        onTap: () => Navigator.of(context).pop(),
        child: Text(label, style: AppTextStyles.navLink.copyWith(fontSize: 14)),
      ),
    );
  }
}