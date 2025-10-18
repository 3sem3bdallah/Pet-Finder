import '../../../../core/networking/api_result.dart';
import '../data_source/favorite_remote_data_source.dart';
import '../models/favorite_model.dart';
import '../models/favorite_request_body.dart';
import '../models/favorite_response.dart';
import '../../domain/repo/favorite_repo.dart';

import '../../../../core/networking/api_error_handler.dart';

class FavoriteRepoImpl extends FavoriteRepo {
  final FavoriteRemoteDataSource favoriteRemoteDataSource;

  FavoriteRepoImpl(this.favoriteRemoteDataSource);
  @override
  Future<ApiResult<FavoriteResponse>> addBreedToFavorite(
    FavoriteRequestBody favoriteRequestBody,
  ) async {
    try {
      final res = await favoriteRemoteDataSource.addBreedToFavorite(
        favoriteRequestBody,
      );

      return Success(res);
    } catch (error) {
      return Failure(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<ApiResult<List<FavoriteModel>>> getFavorites() async {
    try {
      final favorites = await favoriteRemoteDataSource.getFovorites();

      for (var fav in favorites) {
        final details = await favoriteRemoteDataSource.getBreedDetailsByImageId(
          fav.imageId,
        );
        fav.breedDetailsModel = details;
      }

      return Success(favorites);
    } catch (error) {
      return Failure(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<ApiResult<String>> deleteFavorite(int favoriteId) async {
    try {
      final res = await favoriteRemoteDataSource.deleteFavorite(favoriteId);

      return Success(res);
    } catch (error) {
      return Failure(ApiErrorHandler.handle(error));
    }
  }
}
