import 'package:clean_architecture/core/errors/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

abstract class UseCaseParam<T, Param> {
  Future<Either<Failure, T>> call(Param param);
}

abstract class UseCaseNoParam<T> {
  Future<Either<Failure, T>> call();
}

class NoParam extends Equatable {
  @override
  List<Object?> get props => [];
}
