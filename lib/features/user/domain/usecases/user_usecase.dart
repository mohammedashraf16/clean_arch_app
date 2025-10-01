import 'package:clean_arch_app/core/errors/failure.dart';
import 'package:clean_arch_app/core/params/params.dart';
import 'package:clean_arch_app/features/user/domain/entities/user_entity.dart';
import 'package:clean_arch_app/features/user/domain/repos/user_repo.dart';
import 'package:dartz/dartz.dart';

class UserUsecase {
  final UserRepo userRepo;

  UserUsecase({required this.userRepo});
  Future<Either<Failure,UserEntity>> call({required UserParams params})async{
    return await userRepo.getUser(params: params);
  }
}
