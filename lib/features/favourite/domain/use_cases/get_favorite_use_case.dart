import '../../../../core/networking/api_result.dart';
import '../../data/models/favorite_model.dart';
import '../repo/favorite_repo.dart';

class GetFavoriteUseCase {
  final FavoriteRepo favoriteRepo;
  GetFavoriteUseCase(this.favoriteRepo);

  Future<ApiResult<List<FavoriteModel>>> call() => favoriteRepo.getFavorites();
}
