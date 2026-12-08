import 'package:flutter/material.dart';

class AppColors {
  static const Color bgCream = Color(0xFFFAF6F0);
  static const Color cardIvory = Color(0xFFFFFDF9);
  static const Color inputCream = Color(0xFFF6EFE6);
  static const Color brownDark = Color(0xFF3E2723);
  static const Color brownPrimary = Color(0xFF5D4037);
  static const Color brownMuted = Color(0xFF8D6E63);
  static const Color borderTan = Color(0xFFDCCBB8);
  static const Color dangerWarm = Color(0xFFA63A3A);

  static SnackBar buildSnackBar(String message, {bool isError = false}) {
    return SnackBar(
      backgroundColor: isError ? const Color(0xFF8E2424) : brownDark,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      content: Text(message, style: const TextStyle(color: bgCream)),
    );
  }
}
