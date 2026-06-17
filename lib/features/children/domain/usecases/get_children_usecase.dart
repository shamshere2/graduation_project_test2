import 'package:taheal_platform/features/children/domain/models/child_model.dart';
import 'package:taheal_platform/features/children/domain/repositories/children_repository.dart';

class GetChildrenUseCase {
  final ChildrenRepository repository;

  GetChildrenUseCase(this.repository);

  Future<List<ChildModel>> call() async {
    return repository.fetchChildren();
  }
}
