// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'features/image_generation/presentation/cubit/image_generation_cubit.dart';
// import 'features/image_generation/presentation/pages/image_generation_page.dart';
// import 'injection_container.dart' as di;

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (_) => di.sl<ImageGenerationCubit>(),
//       child: MaterialApp(
//         title: 'Pixel Pet App',
//         theme: ThemeData(
//           colorScheme: ColorScheme.fromSeed(
//             seedColor: const Color(0xFF6A5ACD), // Un color morado "pixel"
//             brightness: Brightness.light,
//           ),
//           elevatedButtonTheme: ElevatedButtonThemeData(
//             style: ElevatedButton.styleFrom(
//               padding: const EdgeInsets.symmetric(vertical: 16),
//               textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//           ),
//           useMaterial3: true,
//         ),
//         home: const ImageGenerationPage(),
//       ),
//     );
//   }
// }