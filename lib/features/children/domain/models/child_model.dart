import 'package:taheal_platform/features/children/domain/models/session_model.dart';
import 'package:taheal_platform/features/children/domain/models/skill_progress_model.dart';
import 'package:taheal_platform/features/children/domain/models/task_model.dart';

class ChildModel {
  final String id;
  final String name;
  final int age;
  final String status;
  final double progress;
  final String avatar;
  final String therapistName;
  final List<SkillProgressModel> skills;
  final List<double> weeklyProgress;
  final List<TaskModel> dailyTasks;
  final List<SessionModel> sessions;

  ChildModel({
    required this.id,
    required this.name,
    required this.age,
    required this.status,
    required this.progress,
    required this.avatar,
    required this.therapistName,
    required this.skills,
    required this.weeklyProgress,
    required this.dailyTasks,
    required this.sessions,
  });
}
