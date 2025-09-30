import 'package:clean_arch_app/core/errors/failure.dart';
import 'package:clean_arch_app/features/domain/entities/user_entity.dart';
import 'package:clean_arch_app/features/domain/repos/user_repo.dart';
import 'package:dartz/dartz.dart';

class UserUsecase {
  final UserRepo userRepo;

  UserUsecase({required this.userRepo});
  Future<Either<Failure,UserEntity>> call()async{
    return await userRepo.getUser();
  }
}
