import '../entities/breed_entity.dart';
import '../repo/home_repo.dart';

import '../../../../core/networking/api_result.dart';

class GetBreedUseCase {
  final HomeRepo repo;
  GetBreedUseCase(this.repo);

  Future<ApiResult<List<BreedEntity>>> call() {
    return repo.getBreeds();
  }
}
