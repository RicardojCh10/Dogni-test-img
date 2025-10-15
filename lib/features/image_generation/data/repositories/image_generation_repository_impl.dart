import 'dart:io';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/pet_image.dart';
import '../../domain/repositories/image_generation_repository.dart';
import '../datasources/image_generation_remote_data_source.dart';

class ImageGenerationRepositoryImpl implements ImageGenerationRepository {
  final ImageGenerationRemoteDataSource remoteDataSource;

  ImageGenerationRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, PetImage>> generatePixelArt(File image) async {
    try {
      // Validar que el archivo existe
      if (!await image.exists()) {
        return Left(
          ServerFailure(message: 'El archivo de imagen no existe'),
        );
      }

      // Leer los bytes de la imagen
      final imageBytes = await image.readAsBytes();
      
      // Validar que la imagen no esté vacía
      if (imageBytes.isEmpty) {
        return Left(
          ServerFailure(message: 'La imagen seleccionada está vacía'),
        );
      }

      print("🔄 Procesando imagen de ${imageBytes.length} bytes...");

      // Llamar al data source para generar el pixel art
      final resultBytes = await remoteDataSource.generatePixelArtFromApi(imageBytes);
      
      // Validar que se recibió una imagen válida
      if (resultBytes.isEmpty) {
        return Left(
          ServerFailure(message: 'No se pudo generar la imagen pixel art'),
        );
      }

      print("✅ Pixel art generado exitosamente: ${resultBytes.length} bytes");

      // Retornar la imagen generada
      return Right(PetImage(imageBytes: resultBytes));
      
    } on SocketException catch (e) {
      print("❌ SocketException: $e");
      return Left(
        ServerFailure(message: 'Sin conexión a internet. Verifica tu red.'),
      );
    } on HttpException catch (e) {
      print("❌ HttpException: $e");
      return Left(
        ServerFailure(message: 'Error al conectar con el servidor'),
      );
    } on FormatException catch (e) {
      print("❌ FormatException: $e");
      return Left(
        ServerFailure(message: 'Formato de imagen inválido'),
      );
    } on FileSystemException catch (e) {
      print("❌ FileSystemException: $e");
      return Left(
        ServerFailure(message: 'Error al leer el archivo de imagen'),
      );
    } catch (e) {
      // Capturar cualquier otro error
      print("❌ Error inesperado: $e");
      return Left(
        ServerFailure(message: 'Error inesperado: ${e.toString()}'),
      );
    }
  }
}