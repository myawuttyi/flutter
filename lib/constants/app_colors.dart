import 'package:flutter/material.dart';

/// Aesthetic feminine color palette & design tokens.
class AppColors {
  AppColors._();

  // Core Aesthetic Palette
  static const Color primaryRose = Color(0xFFEC4899); // Rose Pink (#EC4899)
  static const Color secondaryLavender = Color(0xFFA855F7); // Soft Lavender (#A855F7)
  static const Color backgroundBlush = Color(0xFFFFF8FA); // Blush Ivory (#FFF8FA)
  static const Color cardSurface = Color(0xFFFFFFFF); // Pure White (#FFFFFF)
  static const Color cardBorder = Color(0xFFFBCFE8); // Soft Petal Pink (#FBCFE8)
  static const Color textPrimary = Color(0xFF1E1B4B); // Deep Plum (#1E1B4B)

  // Supporting Shades & Accents
  static const Color textSecondary = Color(0xFF6B5B7B); // Muted Mauve Plum
  static const Color textHint = Color(0xFFB5A3C4); // Soft Lilac Grey
  static const Color softPinkSurface = Color(0xFFFDF2F8); // Delicate Pink Tint
  static const Color badgeRoseLight = Color(0xFFFCE7F3); // Light Rose Pill Background
  static const Color starGold = Color(0xFFFBBF24); // Warm Honey Gold
  static const Color successMint = Color(0xFF10B981);

  // Shadows
  static const Color diffusedPinkShadow = Color(0x1AEC4899); // 10% Rose Pink Shadow
  static const Color deeperPinkShadow = Color(0x2EEC4899); // 18% Rose Pink Shadow

  // Gradients
  static const LinearGradient promoBannerGradient = LinearGradient(
    colors: [
      primaryRose, // #EC4899
      secondaryLavender, // #A855F7
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient softCardGradient = LinearGradient(
    colors: [
      Color(0xFFFFF0F6),
      Color(0xFFF5F3FF),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Spacing & Radius Constants
  static const double screenPadding = 20.0;
  static const double searchBarRadius = 30.0;
  static const double bannerRadius = 22.0;
  static const double cardRadius = 20.0;
  static const double bottomSheetRadius = 32.0;
}
