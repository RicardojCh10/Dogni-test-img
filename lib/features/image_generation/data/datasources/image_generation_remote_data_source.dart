import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:image/image.dart' as img;
import 'package:flutter_dotenv/flutter_dotenv.dart';

abstract class ImageGenerationRemoteDataSource {
  Future<Uint8List> generatePixelArtFromApi(Uint8List imageBytes);
}

class ImageGenerationRemoteDataSourceImpl
    implements ImageGenerationRemoteDataSource {
  final String apiKey = dotenv.env['STABILITY_API_KEY'] ?? '';
  // Límite máximo de píxeles permitido por Stability AI
  static const int maxPixels = 9437184; // ~3072x3072

  // Tamaño recomendado para mejor calidad/velocidad
  static const int recommendedMaxWidth = 2048;
  static const int recommendedMaxHeight = 2048;

  @override
  Future<Uint8List> generatePixelArtFromApi(Uint8List imageBytes) async {
    try {
      // 1. Redimensionar la imagen si es necesario
      final resizedImageBytes = await _resizeImageIfNeeded(imageBytes);

      // 2. Enviar a Stability AI
      return await _sendToStabilityAI(resizedImageBytes);
    } catch (e) {
      print("❌ Error en generatePixelArtFromApi: $e");
      rethrow;
    }
  }

  /// Redimensiona la imagen si excede los límites
  Future<Uint8List> _resizeImageIfNeeded(Uint8List imageBytes) async {
    print("📐 Verificando dimensiones de la imagen...");

    // Decodificar la imagen
    final image = img.decodeImage(imageBytes);

    if (image == null) {
      throw Exception("No se pudo decodificar la imagen");
    }

    final width = image.width;
    final height = image.height;
    final totalPixels = width * height;

    print(
      "📊 Dimensiones originales: ${width}x${height} ($totalPixels píxeles)",
    );

    // Si la imagen está dentro de los límites, devolverla sin cambios
    if (totalPixels <= maxPixels &&
        width <= recommendedMaxWidth &&
        height <= recommendedMaxHeight) {
      print("✅ Imagen dentro de los límites permitidos");
      return imageBytes;
    }

    // Calcular nuevas dimensiones manteniendo el aspect ratio
    double scale = 1.0;

    // Calcular escala basada en los píxeles totales
    if (totalPixels > maxPixels) {
      scale = (maxPixels / totalPixels) * 0.95; // 0.95 para estar seguros
    }

    // Ajustar si alguna dimensión excede el máximo recomendado
    if (width > recommendedMaxWidth) {
      final scaleByWidth = recommendedMaxWidth / width;
      scale = scale < scaleByWidth ? scale : scaleByWidth;
    }

    if (height > recommendedMaxHeight) {
      final scaleByHeight = recommendedMaxHeight / height;
      scale = scale < scaleByHeight ? scale : scaleByHeight;
    }

    final newWidth = (width * scale).round();
    final newHeight = (height * scale).round();

    print("🔄 Redimensionando a: ${newWidth}x${newHeight}");

    // Redimensionar la imagen
    final resizedImage = img.copyResize(
      image,
      width: newWidth,
      height: newHeight,
      interpolation: img.Interpolation.linear,
    );

    // Codificar como PNG
    final resizedBytes = Uint8List.fromList(img.encodePng(resizedImage));

    print("✅ Imagen redimensionada: ${resizedBytes.length} bytes");

    return resizedBytes;
  }

  /// Envía la imagen a Stability AI
  Future<Uint8List> _sendToStabilityAI(Uint8List imageBytes) async {
    final endpoint =
        'https://api.stability.ai/v2beta/stable-image/edit/search-and-replace';

    print("📤 Enviando petición a Stability AI...");

    // Crear la petición multipart/form-data
    final request = http.MultipartRequest('POST', Uri.parse(endpoint));

    // Headers
    request.headers.addAll({
      'authorization': 'Bearer $apiKey',
      'accept': 'image/*',
    });

    // Agregar la imagen como archivo
    request.files.add(
      http.MultipartFile.fromBytes('image', imageBytes, filename: 'image.png'),
    );

    // Agregar los campos del formulario
    request.fields.addAll({
     'prompt': '''
Convert the entire image into high-quality pixel art in a 16-bit retro video game style.
Preserve the composition, proportions, and visual identity of everything in the image.
Apply pixel shading, color quantization, and crisp edges to simulate authentic pixel graphics.
Keep all original elements recognizable, as if the photo were remade as a 1990s arcade game.
Use vibrant retro tones, slight glow, and soft dithering for a nostalgic aesthetic.
''',
      'backgroundPrompt': 'pixel art style, vibrant colors',
      'search_prompt': 'entire image',
      'output_format': 'png',
      'style_preset': 'pixel-art',
    });

    // Enviar la petición
    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    print("📊 Status Code: ${response.statusCode}");

    if (response.statusCode == 200) {
      print("✅ Imagen pixel art generada exitosamente");
      return response.bodyBytes;
    } else {
      print("❌ Error Response: ${response.body}");
      throw Exception(
        "Error al generar pixel art (${response.statusCode}): ${response.body}",
      );
    }
  }
}
