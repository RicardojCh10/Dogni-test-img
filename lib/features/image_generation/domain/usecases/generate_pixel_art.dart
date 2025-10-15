// features/image_generation/domain/usecases/generate_pixel_art.dart

import 'dart:io';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart'; // Importar la clase base
import '../entities/pet_image.dart';
import '../repositories/image_generation_repository.dart';

// Ahora implementa la clase base
class GeneratePixelArt implements UseCase<PetImage, File> {
  final ImageGenerationRepository repository;

  GeneratePixelArt(this.repository);

  @override
  Future<Either<Failure, PetImage>> call(File params) async {
    return await repository.generatePixelArt(params);
  }
}