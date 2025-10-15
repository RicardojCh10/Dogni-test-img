import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/image_generation_cubit.dart';
import '../cubit/image_generation_state.dart';

class ResultDisplay extends StatelessWidget {
  final File? selectedImage;

  const ResultDisplay({super.key, this.selectedImage});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
        ),
        child: BlocBuilder<ImageGenerationCubit, ImageGenerationState>(
          builder: (context, state) {
            if (state is ImageGenerationLoading) {
              return const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 16),
                    Text('Generando pixel art...'),
                  ],
                ),
              );
            }
            if (state is ImageGenerationSuccess) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.memory(
                  state.generatedImage.imageBytes,
                  fit: BoxFit.contain,
                ),
              );
            }
            if (state is ImageGenerationError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    'Error: ${state.message}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              );
            }
            // Estado inicial o después de un error
            if (selectedImage != null) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(selectedImage!, fit: BoxFit.contain),
              );
            } else {
              return const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.pets, size: 100, color: Colors.grey),
                    SizedBox(height: 16),
                    Text('Selecciona una foto de tu mascota'),
                  ],
                ),
              );
            }
          },
        ),
      ),
    );
  }
}