import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Typography system for Kemet Travel.
///
/// - Headlines: bold condensed sans (Archivo) — the big "KEMET" / "SIGNATURE JOURNEYS"
/// - Taglines / quotes: italic serif (Playfair Display) — elegant, editorial feel
/// - Body copy: light serif (Playfair Display, regular) — matches the paragraph text
/// - Labels / nav: letter-spaced uppercase sans (Inter) — small caps nav & eyebrow labels
class AppTextStyles {
  AppTextStyles._();

  // Eyebrow / small caps labels e.g. "A CURATORSHIP OF CIVILIZATION", "FEATURED"
  static TextStyle eyebrow = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    letterSpacing: 3,
    color: AppColors.gold,
  );

  static TextStyle navLink = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: 2,
    color: AppColors.textSecondary,
  );

  static TextStyle logo = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    letterSpacing: 3,
    color: AppColors.textPrimary,
  );

  static TextStyle logoSubtitle = GoogleFonts.inter(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    letterSpacing: 2,
    color: AppColors.textSecondary,
  );

  // Big hero word "KEMET"
  static TextStyle heroTitle = GoogleFonts.archivo(
    fontSize: 72,
    fontWeight: FontWeight.w800,
    letterSpacing: 2,
    color: AppColors.textPrimary,
    height: 1.0,
  );

  // Section headlines e.g. "SIGNATURE JOURNEYS", "EXPEDITIONS"
  static TextStyle sectionTitle = GoogleFonts.archivo(
    fontSize: 34,
    fontWeight: FontWeight.w800,
    letterSpacing: 0.5,
    color: AppColors.textPrimary,
  );

  // "NOT TOURS. PASSAGES THROUGH TIME." style heading
  static TextStyle statementTitle = GoogleFonts.archivo(
    fontSize: 30,
    fontWeight: FontWeight.w800,
    height: 1.15,
    color: AppColors.textPrimary,
  );

  // Italic serif taglines e.g. "Where every expedition is a masterpiece..."
  static TextStyle taglineItalic = GoogleFonts.playfairDisplay(
    fontSize: 16,
    fontStyle: FontStyle.italic,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );

  // Body paragraph text
  static TextStyle body = GoogleFonts.playfairDisplay(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    height: 1.6,
    color: AppColors.textSecondary,
  );

  // Big gold stat numbers e.g. "5000+"
  static TextStyle statNumber = GoogleFonts.archivo(
    fontSize: 30,
    fontWeight: FontWeight.w800,
    color: AppColors.gold,
  );

  static TextStyle statLabel = GoogleFonts.inter(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    letterSpacing: 1.5,
    color: AppColors.textMuted,
  );

  // Card titles e.g. "THE LUXOR CHRONICLE"
  static TextStyle cardTitle = GoogleFonts.archivo(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.5,
    color: AppColors.textPrimary,
  );

  static TextStyle cardSubtitle = GoogleFonts.playfairDisplay(
    fontSize: 13,
    fontStyle: FontStyle.italic,
    color: AppColors.textSecondary,
  );

  // CTA button label e.g. "DISCOVER EXPEDITIONS"
  static TextStyle buttonLabel = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    letterSpacing: 2,
    color: AppColors.backgroundBlack,
  );

  static TextStyle footerHeading = GoogleFonts.inter(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    letterSpacing: 2,
    color: AppColors.textMuted,
  );

  static TextStyle footerLink = GoogleFonts.playfairDisplay(
    fontSize: 14,
    color: AppColors.textSecondary,
  );

  static TextStyle footerQuote = GoogleFonts.playfairDisplay(
    fontSize: 12,
    fontStyle: FontStyle.italic,
    color: AppColors.textMuted,
  );
}