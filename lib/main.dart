import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/image_generation/presentation/cubit/image_generation_cubit.dart';
import 'features/image_generation/presentation/pages/image_generation_page.dart';
import 'injection_container.dart' as di; // dependency injection
import 'package:flutter_dotenv/flutter_dotenv.dart'; // 👈 Importa dotenv

Future<void> main() async {
  // Asegúrate de inicializar antes de todo
  WidgetsFlutterBinding.ensureInitialized();

  // Carga las variables desde el archivo .env
  await dotenv.load(fileName: ".env");

  // Inicializa la inyección de dependencias después de dotenv
  di.init(); // Inicializa la inyección de dependencias
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di.sl<ImageGenerationCubit>(),
      child: MaterialApp(
        title: 'Pixel Pet App',
        debugShowCheckedModeBanner: false,

        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const ImageGenerationPage(),
      ),
    );
  }
}
