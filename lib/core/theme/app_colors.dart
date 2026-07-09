import 'package:flutter/material.dart';

/// Color palette extracted from the Kemet Travel website.
/// Dark, museum-like backgrounds with a single gold accent.
class AppColors {
  AppColors._();

  // Backgrounds
  static const Color backgroundDark = Color(0xFF0B0F14); // hero / top sections
  static const Color backgroundBlack = Color(0xFF060606); // deep sections / footer
  static const Color overlayScrim = Color(0xCC000000); // image darkening overlay

  // Accent
  static const Color gold = Color(0xFFC7A03D);
  static const Color goldBright = Color(0xFFD9B658);

  // Text
  static const Color textPrimary = Color(0xFFF5F2EA); // near-white headings
  static const Color textSecondary = Color(0xFFA6A29A); // muted gray body/captions
  static const Color textMuted = Color(0xFF6E6B64); // footer copyright, faint labels

  // Borders / dividers
  static const Color divider = Color(0xFF2A2A28);
}