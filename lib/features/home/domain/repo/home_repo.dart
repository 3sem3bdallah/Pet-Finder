import '../../../../core/networking/api_result.dart';
import '../entities/breed_entity.dart';

abstract class HomeRepo {
  Future<ApiResult<List<BreedEntity>>> getBreeds();
}
