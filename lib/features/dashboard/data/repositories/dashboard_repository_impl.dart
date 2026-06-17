import 'dart:async';
import 'package:taheal_platform/features/dashboard/domain/models/dashboard_overview_model.dart';
import 'package:taheal_platform/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:taheal_platform/features/children/domain/models/child_model.dart';
import 'package:taheal_platform/features/children/domain/models/session_model.dart';
import 'package:taheal_platform/features/children/domain/models/skill_progress_model.dart';
import 'package:taheal_platform/features/children/domain/models/task_model.dart';
import 'package:taheal_platform/features/reports/domain/models/report_model.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  @override
  Future<DashboardOverviewModel> fetchDashboardOverview() async {
    await Future<void>.delayed(const Duration(milliseconds: 550));

    final children = [
      ChildModel(
        id: 'child_1',
        name: 'جود',
        age: 6,
        status: 'ممتاز',
        progress: 0.82,
        avatar:
            'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=200&q=80',
        therapistName: 'أ. روان',
        skills: [
          SkillProgressModel(name: 'التواصل', percent: 0.82),
          SkillProgressModel(name: 'التوازن', percent: 0.7),
          SkillProgressModel(name: 'الإدراك', percent: 0.66),
          SkillProgressModel(name: 'الاستجابة', percent: 0.9),
        ],
        weeklyProgress: [0.4, 0.55, 0.65, 0.72, 0.8, 0.82],
        dailyTasks: [
          TaskModel(
            title: 'تمارين التواصل',
            description: 'استخدم بطاقات للتعرف على الكلمات',
            completed: true,
          ),
          TaskModel(
            title: 'لعبة التوازن',
            description: 'الوقوف على ساق واحدة لمدة 15 ثانية',
            completed: false,
          ),
        ],
        sessions: [
          SessionModel(
            title: 'جلسة علاج حديثي',
            date: '18 مايو',
            duration: '45 دقيقة',
            therapistName: 'أ. روان',
            status: 'مكتمل',
          ),
          SessionModel(
            title: 'جلسة تطوير إدراكي',
            date: '25 مايو',
            duration: '50 دقيقة',
            therapistName: 'أ. ندى',
            status: 'قيد التنفيذ',
          ),
        ],
      ),
      ChildModel(
        id: 'child_2',
        name: 'ريان',
        age: 5,
        status: 'متوسط',
        progress: 0.64,
        avatar:
            'https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?auto=format&fit=crop&w=200&q=80',
        therapistName: 'أ. اسماء',
        skills: [
          SkillProgressModel(name: 'التواصل', percent: 0.65),
          SkillProgressModel(name: 'التوازن', percent: 0.5),
          SkillProgressModel(name: 'الإدراك', percent: 0.6),
          SkillProgressModel(name: 'الاستجابة', percent: 0.78),
        ],
        weeklyProgress: [0.3, 0.45, 0.5, 0.55, 0.6, 0.64],
        dailyTasks: [
          TaskModel(
            title: 'تمرين الذاكرة',
            description: 'ترتيب الأشكال حسب اللون',
            completed: false,
          ),
          TaskModel(
            title: 'نشاط الاستجابة',
            description: 'التقاط الأجسام عند الإشارة',
            completed: true,
          ),
        ],
        sessions: [
          SessionModel(
            title: 'جلسة حركية',
            date: '17 مايو',
            duration: '40 دقيقة',
            therapistName: 'أ. اسماء',
            status: 'مكتمل',
          ),
        ],
      ),
    ];

    final reports = [
      ReportModel(
        id: 'report_1',
        childName: 'جود',
        date: '24 مايو 2026',
        status: 'ممتاز',
        overallProgress: 0.82,
        skills: [
          SkillProgressModel(name: 'التواصل', percent: 0.82),
          SkillProgressModel(name: 'التوازن', percent: 0.7),
        ],
        therapistNotes: 'الجود أظهر مرونة كبيرة في جلسات الأسبوع الأخير.',
        recommendations: 'زيادة عدد جلسات التواصل السمعي مرات أسبوعياً.',
      ),
      ReportModel(
        id: 'report_2',
        childName: 'ريان',
        date: '22 مايو 2026',
        status: 'متوسط',
        overallProgress: 0.64,
        skills: [
          SkillProgressModel(name: 'الإدراك', percent: 0.6),
          SkillProgressModel(name: 'الاستجابة', percent: 0.78),
        ],
        therapistNotes: 'ريان يتحسن بثبات، يحتاج دعم في السيطرة الحركية.',
        recommendations: 'تنفيذ أنشطة التوازن اليومي وتقسيم المهام الطويلة.',
      ),
    ];

    return DashboardOverviewModel(
      totalChildren: children.length,
      overallProgress: 0.74,
      lastSession: '25 مايو 2026',
      nextSession: '28 مايو 2026',
      childrenPreview: children,
      latestReports: reports,
    );
  }
}
