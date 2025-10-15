import 'dart:typed_data';
import 'package:equatable/equatable.dart';

class PetImage extends Equatable {
  final Uint8List imageBytes;

  const PetImage({required this.imageBytes});

  @override
  List<Object?> get props => [imageBytes];
}