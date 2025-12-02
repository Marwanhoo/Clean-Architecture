import 'package:clean_architecture/core/utils/api_services.dart';
import 'package:clean_architecture/features/home/data/data_source/local/home_local_data_source.dart';
import 'package:clean_architecture/features/home/data/data_source/remote/home_remote_data_source.dart';
import 'package:clean_architecture/features/home/data/repository/home_repo_impl.dart';
import 'package:clean_architecture/features/home/domain/repository/home_repository.dart';
import 'package:clean_architecture/features/home/domain/usecase/fetch_featured_books_use_case.dart';
import 'package:clean_architecture/features/home/presentation/cubit/featured_books/featured_books_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setup() {
  // ----- Core -----
  getIt.registerLazySingleton<Dio>(() {
    return Dio();
  });
  getIt.registerLazySingleton<ApiServices>(() {
    return ApiServices(getIt.get<Dio>());
  });

  // ----- Data Sources -----
  getIt.registerLazySingleton<HomeRemoteDataSource>(() {
    return HomeRemoteDataSourceImpl(apiServices: getIt.get<ApiServices>());
  });

  getIt.registerLazySingleton<HomeLocalDataSource>(() {
    return HomeLocalDataSourceImpl();
  });

  // ----- Repository -----
  getIt.registerLazySingleton<HomeRepository>(() {
    return HomeRepoImpl(
      homeRemoteDataSource: getIt.get<HomeRemoteDataSource>(),
      homeLocalDataSource: getIt.get<HomeLocalDataSource>(),
    );
  });

  // ----- UseCases -----
  getIt.registerLazySingleton<FetchFeaturedBooksUseCase>(() {
    return FetchFeaturedBooksUseCase(
      homeRepository: getIt.get<HomeRepository>(),
    );
  });

  // ----- Cubits -----
  getIt.registerFactory<FeaturedBooksCubit>(() {
    return FeaturedBooksCubit(
      fetchFeaturedBooksUseCase: getIt.get<FetchFeaturedBooksUseCase>(),
    );
  });
}
