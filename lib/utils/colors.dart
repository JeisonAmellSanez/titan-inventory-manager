import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF3F51B5); // Indigo
  static const Color primaryDark = Color(0xFF303F9F);
  static const Color accent = Color(0xFFFF4081);
  
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFA726);
  static const Color danger = Color(0xFFF44336);
  static const Color info = Color(0xFF2196F3);
  
  static const Color cardBackground = Colors.white;
  static const Color background = Color(0xFFF5F5F5);
  
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  
  // Colores para niveles de stock
  static const Color stockAlto = Color(0xFF4CAF50);
  static const Color stockMedio = Color(0xFFFFA726);
  static const Color stockBajo = Color(0xFFF44336);
  
  static Color getStockColor(int cantidad) {
    if (cantidad >= 20) return stockAlto;
    if (cantidad >= 10) return stockMedio;
    return stockBajo;
  }
}
