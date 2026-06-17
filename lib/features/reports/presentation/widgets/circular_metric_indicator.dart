import 'package:flutter/material.dart';
import 'package:taheal_platform/core/constants/app_colors.dart';
import 'package:taheal_platform/core/constants/app_text_styles.dart';
import 'progress_percentage_widget.dart';

/// Circular progress ring with a centered animated percentage display.
class CircularMetricIndicator extends StatelessWidget {
  final int percentage;
  final Color color;
  final double size;
  final double strokeWidth;
  final double numberFontSize;
  final double symbolFontSize;
  final String? label;
  final Duration animationDuration;

  const CircularMetricIndicator({
    super.key,
    required this.percentage,
    required this.color,
    this.size = 88,
    this.strokeWidth = 7,
    this.numberFontSize = 22,
    this.symbolFontSize = 11,
    this.label,
    this.animationDuration = const Duration(milliseconds: 650),
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: percentage.toDouble()),
      duration: animationDuration,
      curve: Curves.easeOutCubic,
      builder: (context, animatedValue, _) {
        final displayValue = animatedValue.round().clamp(0, 100);

        return SizedBox(
          width: size,
          height: size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Padding(
                padding: EdgeInsets.all(strokeWidth / 2),
                child: CircularProgressIndicator(
                  value: animatedValue / 100,
                  strokeWidth: strokeWidth,
                  strokeCap: StrokeCap.round,
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                  backgroundColor: color.withOpacity(0.18),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(strokeWidth + 4),
                child: label == null
                    ? ProgressPercentageWidget(
                        value: displayValue,
                        color: color,
                        numberFontSize: numberFontSize,
                        symbolFontSize: symbolFontSize,
                      )
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ProgressPercentageWidget(
                            value: displayValue,
                            color: color,
                            numberFontSize: numberFontSize,
                            symbolFontSize: symbolFontSize,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            label!,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.labelSmall.copyWith(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w600,
                              height: 1.2,
                            ),
                          ),
                        ],
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
