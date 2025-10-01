import 'package:clean_arch_app/core/connection/network_info.dart';
import 'package:clean_arch_app/core/errors/exceptions.dart';
import 'package:clean_arch_app/core/errors/failure.dart';
import 'package:clean_arch_app/core/params/params.dart';
import 'package:clean_arch_app/features/user/data/datasources/user_local_data_source.dart';
import 'package:clean_arch_app/features/user/data/datasources/user_remote_data_source.dart';
import 'package:clean_arch_app/features/user/domain/entities/user_entity.dart';
import 'package:clean_arch_app/features/user/domain/repos/user_repo.dart';
import 'package:dartz/dartz.dart';

class UserRepositoryImpl extends UserRepo {
  final NetworkInfo networkInfo;
  final UserRemoteDataSource remoteDataSource;
  final UserLocalDataSource localDataSource;
  UserRepositoryImpl(
      {required this.remoteDataSource,
        required this.localDataSource,
        required this.networkInfo});
  @override
  Future<Either<Failure, UserEntity>> getUser({required UserParams params}) async {
    if (await networkInfo.isConnected!) {
      try {
        final remoteUser = await remoteDataSource.getUser(params);
        localDataSource.cacheUser(remoteUser);
        return Right(remoteUser);
      } on ServerException catch (e) {
        return Left(Failure(errorMessage: e.errorModel.errorMessage));
      }
    } else {
      try {
        final localUser = await localDataSource.getLastUser();
        return Right(localUser);
      } on CacheException catch (e) {
        return Left(Failure(errorMessage: e.errorMessage));
      }
    }
  }
}