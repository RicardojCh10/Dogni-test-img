import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../cubit/image_generation_cubit.dart';
import '../cubit/image_generation_state.dart';

class ImageGenerationPage extends StatefulWidget {
  const ImageGenerationPage({super.key});

  @override
  State<ImageGenerationPage> createState() => _ImageGenerationPageState();
}

class _ImageGenerationPageState extends State<ImageGenerationPage> {
  File? _selectedImage;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pixel Pet'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Área para mostrar la imagen seleccionada y el resultado
              Expanded(
                child: BlocBuilder<ImageGenerationCubit, ImageGenerationState>(
                  builder: (context, state) {
                    if (state is ImageGenerationLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (state is ImageGenerationSuccess) {
                      return Image.memory(state.generatedImage.imageBytes);
                    }
                    if (state is ImageGenerationError) {
                      return Center(child: Text('Error: ${state.message}'));
                    }
                    // Muestra la imagen seleccionada o un placeholder
                    return _selectedImage == null
                        ? const Icon(Icons.pets, size: 100, color: Colors.grey)
                        : Image.file(_selectedImage!);
                  },
                ),
              ),
              const SizedBox(height: 24),
              
              // Botones de acción
              ElevatedButton.icon(
                onPressed: _pickImage,
                icon: const Icon(Icons.image_search),
                label: const Text('Seleccionar Mascota'),
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: () {
                  if (_selectedImage != null) {
                    context.read<ImageGenerationCubit>().generateImage(_selectedImage!);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Por favor, selecciona una imagen primero')),
                    );
                  }
                },
                icon: const Icon(Icons.auto_awesome),
                label: const Text('Convertir a Pixel Art'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Theme.of(context).colorScheme.onPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}