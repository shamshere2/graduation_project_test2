import 'package:flutter/material.dart';
import 'package:taheal_platform/core/constants/app_colors.dart';
import 'package:taheal_platform/core/constants/app_text_styles.dart';
import 'circular_metric_indicator.dart';

class AiAnalysisSummaryCard extends StatelessWidget {
  final int progressPercentage;
  final String subtitle;

  const AiAnalysisSummaryCard({
    super.key,
    required this.progressPercentage,
    this.subtitle = 'الأداء الحالي للطفل إيجابي جداً',
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.primary.withOpacity(0.1),
              AppColors.primary.withOpacity(0.05),
            ],
          ),
          border: Border.all(
            color: AppColors.primary.withOpacity(0.2),
            width: 1,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Center(
              child: CircularMetricIndicator(
                percentage: progressPercentage,
                color: AppColors.primary,
                size: 128,
                strokeWidth: 9,
                numberFontSize: 32,
                symbolFontSize: 14,
                label: 'التقدم',
              ),
            ),
            const SizedBox(height: 20),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
