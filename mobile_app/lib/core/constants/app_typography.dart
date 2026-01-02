import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTypography {
  // Font Family: Lato is clean, professional, and readable for medical data or Inter.
  // Using Inter for a very modern look.
  static final textTheme = GoogleFonts.interTextTheme();

  // Font Sizes (using .sp for scalability)
  static double get h1Size => 32.sp;
  static double get h2Size => 24.sp;
  static double get h3Size => 20.sp;
  static double get bodyLargeSize => 16.sp;
  static double get bodyMediumSize => 14.sp;
  static double get bodySmallSize => 12.sp;
  static double get captionSize => 10.sp;

  // Icon Sizes (using .w or .h, usually .sp or .r for square icons)
  static double get iconSmall => 16.r;
  static double get iconMedium => 24.r;
  static double get iconLarge => 32.r;
  static double get iconXLarge => 48.r;

  // Text Styles

  // Headings
  static TextStyle get h1 => GoogleFonts.inter(
    fontSize: h1Size,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static TextStyle get h2 => GoogleFonts.inter(
    fontSize: h2Size,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static TextStyle get h3 => GoogleFonts.inter(
    fontSize: h3Size,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  // Body Text
  static TextStyle get bodyLarge => GoogleFonts.inter(
    fontSize: bodyLargeSize,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
  );

  static TextStyle get bodyMedium => GoogleFonts.inter(
    fontSize: bodyMediumSize,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
  );

  static TextStyle get bodySmall => GoogleFonts.inter(
    fontSize: bodySmallSize,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
  );

  static TextStyle get caption => GoogleFonts.inter(
    fontSize: captionSize,
    fontWeight: FontWeight.w500,
    color: AppColors.textHint,
  );

  // Button Text
  static TextStyle get button => GoogleFonts.inter(
    fontSize: bodyMediumSize,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );
}
