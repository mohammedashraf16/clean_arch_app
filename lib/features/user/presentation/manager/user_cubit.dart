import 'package:bloc/bloc.dart';
import 'package:clean_arch_app/core/connection/network_info.dart';
import 'package:clean_arch_app/core/database/api/dio_consumer.dart';
import 'package:clean_arch_app/core/database/cache/cache_helper.dart';
import 'package:clean_arch_app/core/params/params.dart';
import 'package:clean_arch_app/features/user/data/datasources/user_local_data_source.dart';
import 'package:clean_arch_app/features/user/data/datasources/user_remote_data_source.dart';
import 'package:clean_arch_app/features/user/data/repos/user_repo_impl.dart';
import 'package:clean_arch_app/features/user/domain/entities/user_entity.dart';
import 'package:clean_arch_app/features/user/domain/usecases/user_usecase.dart';
import 'package:data_connection_checker_tv/data_connection_checker.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';

part 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  UserCubit() : super(UserInitial());

  eitherFailureOrUser(int id) async {
    emit(GetUserLoading());
    final failureOrUser = await UserUsecase(
      userRepo: UserRepositoryImpl(
          remoteDataSource: UserRemoteDataSource(apiConsumer: DioConsumer(dio: Dio())),
          localDataSource: UserLocalDataSource(cacheHelper: CacheHelper()),
          networkInfo: NetworkInfoImpl(DataConnectionChecker())),
    ).call(
      params: UserParams(
        id: id.toString(),
      ),
    );

    failureOrUser.fold(
          (failure) => emit(GetUserFailure(errorMessage: failure.errorMessage)),
          (user) => emit(GetUserSuccess(userEntity: user)),
    );
  }
}