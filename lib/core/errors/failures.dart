import 'package:equatable/equatable.dart';

// Clase base abstracta para todos los fallos de la aplicación.
abstract class Failure extends Equatable {
  final String message;

  const Failure({required this.message});

  @override
  List<Object> get props => [message];
}

// Fallo específico para cuando hay un problema con el servidor o la API.
class ServerFailure extends Failure {
  const ServerFailure({required super.message});
}

// Fallo para cuando no se puede acceder a la caché o datos locales.
class CacheFailure extends Failure {
  const CacheFailure({required super.message});
}