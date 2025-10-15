import 'package:equatable/equatable.dart';
import '../../domain/entities/pet_image.dart';

abstract class ImageGenerationState extends Equatable {
  const ImageGenerationState();
  @override
  List<Object> get props => [];
}

class ImageGenerationInitial extends ImageGenerationState {}

class ImageGenerationLoading extends ImageGenerationState {}

class ImageGenerationSuccess extends ImageGenerationState {
  final PetImage generatedImage;
  const ImageGenerationSuccess({required this.generatedImage});
  @override
  List<Object> get props => [generatedImage];
}

class ImageGenerationError extends ImageGenerationState {
  final String message;
  const ImageGenerationError({required this.message});
  @override
  List<Object> get props => [message];
}