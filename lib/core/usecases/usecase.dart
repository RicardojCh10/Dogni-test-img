import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../errors/failures.dart';

// Clase base abstracta para los casos de uso.
// Define que cada caso de uso debe tener un método `call`.
// Type: El tipo de dato que devuelve el caso de uso en caso de éxito.
// Params: Los parámetros que necesita el caso de uso para ejecutarse.
abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

// Clase de utilidad para casos de uso que no necesitan parámetros.
class NoParams extends Equatable {
  @override
  List<Object> get props => [];
}