import 'package:clean_arch_app/core/errors/failure.dart';
import 'package:clean_arch_app/features/domain/entities/user_entity.dart';
import 'package:dartz/dartz.dart';

abstract class UserRepo{
  Future<Either<Failure,UserEntity>> getUser();
}