import 'package:taheal_platform/features/children/domain/models/skill_progress_model.dart';

class ReportModel {
  final String id;
  final String childName;
  final String date;
  final String status;
  final double overallProgress;
  final List<SkillProgressModel> skills;
  final String therapistNotes;
  final String recommendations;

  ReportModel({
    required this.id,
    required this.childName,
    required this.date,
    required this.status,
    required this.overallProgress,
    required this.skills,
    required this.therapistNotes,
    required this.recommendations,
  });
}
