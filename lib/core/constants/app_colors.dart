import 'package:flutter/material.dart';

/// Centralized color palette following the modern iOS blue & white design system.
abstract final class AppColors {
  static const Color primary = Color(0xFF2563EB);
  static const Color secondary = Color(0xFF3B82F6);
  static const Color background = Color(0xFFF8FAFC);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color primaryText = Color(0xFF0F172A);
  static const Color secondaryText = Color(0xFF64748B);
  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);

  // Subtle surface and border tokens
  static const Color border = Color(0xFFE2E8F0);
  static const Color divider = Color(0xFFF1F5F9);
  static const Color inputFill = Color(0xFFF8FAFC);
  static const Color primaryTint = Color(0xFFEFF6FF);
  static const Color secondaryTint = Color(0xFFDBEAFE);
  static const Color successTint = Color(0xFFECFDF5);
  static const Color warningTint = Color(0xFFFFFBEB);
  static const Color errorTint = Color(0xFFFEF2F2);
  static const Color shadow = Color(0x0D0F172A);
}
