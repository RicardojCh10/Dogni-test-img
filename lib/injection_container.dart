import 'package:get_it/get_it.dart';
import 'features/image_generation/data/datasources/image_generation_remote_data_source.dart';
import 'features/image_generation/data/repositories/image_generation_repository_impl.dart';
import 'features/image_generation/domain/repositories/image_generation_repository.dart';
import 'features/image_generation/domain/usecases/generate_pixel_art.dart';
import 'features/image_generation/presentation/cubit/image_generation_cubit.dart';

final sl = GetIt.instance; // Service Locator

void init() {
  // Cubit
  sl.registerFactory(() => ImageGenerationCubit(generatePixelArtUseCase: sl()));

  // Use Cases
  sl.registerLazySingleton(() => GeneratePixelArt(sl()));

  // Repository
  sl.registerLazySingleton<ImageGenerationRepository>(
      () => ImageGenerationRepositoryImpl(remoteDataSource: sl()));

  // Data Sources
  sl.registerLazySingleton<ImageGenerationRemoteDataSource>(
      () => ImageGenerationRemoteDataSourceImpl());
}