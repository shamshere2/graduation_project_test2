import 'package:taheal_platform/features/children/domain/models/child_model.dart';

abstract class ChildrenRepository {
  Future<List<ChildModel>> fetchChildren();

  Future<ChildModel> fetchChildById(String id);

  /// TODO: Replace mock mapping with API models from fetchChildProgress.
  Future<Map<String, dynamic>> fetchChildProgress(String childId);

  /// TODO: Replace mock mapping with API models from fetchChildHomePlan.
  Future<Map<String, dynamic>> fetchChildHomePlan(String childId);

  /// TODO: Replace mock mapping with API models from fetchChildSessions.
  Future<List<Map<String, dynamic>>> fetchChildSessions(String childId);
}
