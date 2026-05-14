import 'package:flutter/material.dart';

class LingoFlowColors {
  // Primary Colors
  static const Color primaryBlue = Color(0xFF6C63FF);
  static const Color primaryPurple = Color(0xFF8E24AA);
  
  // Backgrounds
  static const Color background = Color(0xFFF8F9FE);
  static const Color cardBackground = Colors.white;
  
  // UI Elements
  static const Color softBlue = Color(0xFFE3F2FD);
  static const Color softPurple = Color(0xFFF3E5F5);
  static const Color lightGray = Color(0xFFF5F5F5);
  static const Color textMain = Color(0xFF2D3436);
  static const Color textSecondary = Color(0xFF636E72);
  
  // Gradients
  static const Gradient primaryGradient = LinearGradient(
    colors: [primaryBlue, primaryPurple],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const Gradient softBlueGradient = LinearGradient(
    colors: [Color(0xFFE0C3FC), Color(0xFF8EC5FC)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Status Colors
  static const Color success = Color(0xFF00B894);
  static const Color error = Color(0xFFD63031);
  static const Color warning = Color(0xFFFDCB6E);
}
