/// Remote API contract for child profile details.
/// TODO: Wire to DioClient when backend endpoints are confirmed.
abstract class ChildrenRemoteDataSource {
  Future<Map<String, dynamic>> fetchChildProgress(String childId);

  Future<Map<String, dynamic>> fetchChildHomePlan(String childId);

  Future<List<Map<String, dynamic>>> fetchChildSessions(String childId);
}

class ChildrenRemoteDataSourceImpl implements ChildrenRemoteDataSource {
  const ChildrenRemoteDataSourceImpl();

  @override
  Future<Map<String, dynamic>> fetchChildProgress(String childId) async {
    // TODO: GET /children/$childId/progress
    throw UnimplementedError('fetchChildProgress not implemented');
  }

  @override
  Future<Map<String, dynamic>> fetchChildHomePlan(String childId) async {
    // TODO: GET /children/$childId/home-plan
    throw UnimplementedError('fetchChildHomePlan not implemented');
  }

  @override
  Future<List<Map<String, dynamic>>> fetchChildSessions(String childId) async {
    // TODO: GET /children/$childId/sessions
    throw UnimplementedError('fetchChildSessions not implemented');
  }
}
