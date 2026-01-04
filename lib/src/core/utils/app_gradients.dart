import 'package:flutter/material.dart';
import 'package:rank_rusher/src/core/utils/app_colors.dart';

class AppGradients {
  // ================= PRIMARY =================
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [
      AppColors.primaryLight,
      AppColors.accentLight,
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ================= SECONDARY =================
  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [
      AppColors.accentLight,
      AppColors.primaryLight,
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
