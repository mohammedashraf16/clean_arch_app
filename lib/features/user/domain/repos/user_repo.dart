import 'package:clean_arch_app/core/errors/failure.dart';
import 'package:clean_arch_app/core/params/params.dart';
import 'package:clean_arch_app/features/user/domain/entities/user_entity.dart';
import 'package:dartz/dartz.dart';

abstract class UserRepo{
  Future<Either<Failure,UserEntity>> getUser({required UserParams params});
}