import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/generate_pixel_art.dart';
import 'image_generation_state.dart';

class ImageGenerationCubit extends Cubit<ImageGenerationState> {
  final GeneratePixelArt generatePixelArtUseCase;

  ImageGenerationCubit({required this.generatePixelArtUseCase})
      : super(ImageGenerationInitial());

  Future<void> generateImage(File image) async {
    emit(ImageGenerationLoading());
    final result = await generatePixelArtUseCase(image);
    result.fold(
      (failure) => emit(ImageGenerationError(message: failure.message)),
      (petImage) => emit(ImageGenerationSuccess(generatedImage: petImage)),
    );
  }
}