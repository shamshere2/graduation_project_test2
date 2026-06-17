import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../shared/widgets/status_badge.dart';

class RehabilitationPlanPage extends StatelessWidget {
  const RehabilitationPlanPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tableData = [
      {
        'child': 'أحمد محمد',
        'month': 'مايو',
        'status': 'نشط',
        'progress': 'ممتاز',
      },
      {
        'child': 'فاطمة علي',
        'month': 'مايو',
        'status': 'مكتمل',
        'progress': 'متوسط',
      },
      {
        'child': 'أحمد محمد',
        'month': 'أبريل',
        'status': 'مكتمل',
        'progress': 'ممتاز',
      },
      {
        'child': 'فاطمة علي',
        'month': 'أبريل',
        'status': 'مكتمل',
        'progress': 'ممتاز',
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('خطة التأهيل'),
        centerTitle: true,
        backgroundColor: AppColors.surface,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'جدول التأهيل',
                style: AppTextStyles.titleLarge.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'متابعة شاملة لخطط التأهيل الشهرية',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 24),

              // Table
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.secondary, width: 1),
                    color: AppColors.surface,
                  ),
                  child: DataTable(
                    columnSpacing: 24,
                    dataRowHeight: 60,
                    headingRowHeight: 50,
                    headingRowColor: MaterialStateProperty.all(
                      AppColors.secondary,
                    ),
                    columns: [
                      DataColumn(
                        label: Text(
                          'اسم الطفل',
                          style: AppTextStyles.labelSmall.copyWith(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'الشهر',
                          style: AppTextStyles.labelSmall.copyWith(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'الحالة',
                          style: AppTextStyles.labelSmall.copyWith(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'التقدم',
                          style: AppTextStyles.labelSmall.copyWith(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                    rows: tableData.map((row) {
                      return DataRow(
                        cells: [
                          DataCell(
                            Text(
                              row['child'] as String,
                              style: AppTextStyles.bodySmall.copyWith(
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          DataCell(
                            Text(
                              row['month'] as String,
                              style: AppTextStyles.bodySmall.copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                          DataCell(
                            StatusBadge(status: row['status'] as String),
                          ),
                          DataCell(
                            StatusBadge(status: row['progress'] as String),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Legend
              Text(
                'معلومات إضافية',
                style: AppTextStyles.titleSmall.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              _LegendItem(label: 'الحالات', items: ['نشط', 'مكتمل']),
              const SizedBox(height: 12),
              _LegendItem(label: 'مستويات التقدم', items: ['ممتاز', 'متوسط']),
            ],
          ),
        ),
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final String label;
  final List<String> items;

  const _LegendItem({required this.label, required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.secondary, width: 1),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTextStyles.labelSmall.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            children: items.map((item) => StatusBadge(status: item)).toList(),
          ),
        ],
      ),
    );
  }
}
