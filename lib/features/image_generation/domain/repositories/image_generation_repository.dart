import 'dart:typed_data';
import 'dart:io';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/pet_image.dart';

// Contrato que define qué se puede hacer
abstract class ImageGenerationRepository {
  Future<Either<Failure, PetImage>> generatePixelArt(File image);
}