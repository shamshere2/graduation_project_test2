import 'package:flutter/material.dart';
import 'package:taheal_platform/core/constants/app_colors.dart';
import 'package:taheal_platform/core/constants/app_text_styles.dart';

/// Stacked percentage display: large number with a smaller % symbol beneath.
class ProgressPercentageWidget extends StatelessWidget {
  final int value;
  final Color color;
  final double numberFontSize;
  final double symbolFontSize;

  const ProgressPercentageWidget({
    super.key,
    required this.value,
    required this.color,
    this.numberFontSize = 24,
    this.symbolFontSize = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '$value',
          textAlign: TextAlign.center,
          style: AppTextStyles.displayMedium.copyWith(
            fontSize: numberFontSize,
            fontWeight: FontWeight.w800,
            color: color,
            height: 1,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          '%',
          textAlign: TextAlign.center,
          style: AppTextStyles.labelSmall.copyWith(
            fontSize: symbolFontSize,
            fontWeight: FontWeight.w600,
            color: color,
            height: 1,
          ),
        ),
      ],
    );
  }
}

/// Resolves metric score color using [AppColors] thresholds.
Color metricScoreColor(int score) {
  if (score >= 75) return AppColors.accent;
  if (score >= 60) return AppColors.primary;
  return AppColors.primaryDark;
}
