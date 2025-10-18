import 'package:get_it/get_it.dart';
import '../networking/api_service.dart';
import '../networking/dio_factory.dart';
import '../../features/favourite/data/data_source/favorite_remote_data_source.dart';
import '../../features/favourite/data/repo/favorite_repo_impl.dart';
import '../../features/favourite/domain/repo/favorite_repo.dart';
import '../../features/favourite/domain/use_cases/add_favorite_use_case.dart';
import '../../features/favourite/domain/use_cases/delete_favorite_use_case.dart';
import '../../features/favourite/domain/use_cases/get_favorite_use_case.dart';
import '../../features/favourite/presentation/controller/favorite_cubit.dart';
import '../../features/home/data/data_source/home_remote_data_source.dart';
import '../../features/home/data/repo/home_repo_impl.dart';
import '../../features/home/domain/repo/home_repo.dart';
import '../../features/home/domain/use_cases/get_breed_use_case.dart';
import '../../features/home/presentation/controller/home_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupGetIt() async {
  // Dio
  getIt.registerLazySingleton(() => DioFactory.getDio());

  // ApiService
  getIt.registerLazySingleton<ApiService>(() => ApiService(getIt()));

  // DataSource
  getIt.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSource(getIt<ApiService>()),
  );

  // Repository
  getIt.registerLazySingleton<HomeRepo>(
    () => HomeRepoImpl(getIt<HomeRemoteDataSource>()),
  );

  // UseCases
  getIt.registerLazySingleton(() => GetBreedUseCase(getIt<HomeRepo>()));
  // Home Cubit
  getIt.registerFactory(() => HomeCubit(getIt<GetBreedUseCase>()));

  // favorite
  getIt.registerLazySingleton<FavoriteRemoteDataSource>(
    () => FavoriteRemoteDataSource(getIt<ApiService>()),
  );

  getIt.registerLazySingleton<FavoriteRepo>(
    () => FavoriteRepoImpl(getIt<FavoriteRemoteDataSource>()),
  );

  getIt.registerLazySingleton(() => AddFavoriteUseCase(getIt<FavoriteRepo>()));
  getIt.registerLazySingleton(() => GetFavoriteUseCase(getIt<FavoriteRepo>()));
  getIt.registerLazySingleton(
    () => DeleteFavoriteUseCase(getIt<FavoriteRepo>()),
  );

  getIt.registerFactory(
    () => FavoriteCubit(
      getIt<AddFavoriteUseCase>(),
      getIt<GetFavoriteUseCase>(),
      getIt<DeleteFavoriteUseCase>(),
    ),
  );
}
