import '../../../../core/networking/api_result.dart';
import '../../data/models/favorite_model.dart';
import '../../data/models/favorite_request_body.dart';
import '../../data/models/favorite_response.dart';

abstract class FavoriteRepo {
  Future<ApiResult<FavoriteResponse>> addBreedToFavorite(
    FavoriteRequestBody favoriteRequestBody,
  );

  Future<ApiResult<List<FavoriteModel>>> getFavorites();

  Future<ApiResult<String>> deleteFavorite(int favoriteId);
}
