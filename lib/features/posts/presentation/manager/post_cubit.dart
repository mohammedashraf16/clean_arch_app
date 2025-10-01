import 'package:bloc/bloc.dart';
import 'package:clean_arch_app/core/connection/network_info.dart';
import 'package:clean_arch_app/core/database/api/dio_consumer.dart';
import 'package:clean_arch_app/core/database/cache/cache_helper.dart';
import 'package:clean_arch_app/core/params/params.dart';
import 'package:clean_arch_app/features/posts/data/data_sources/post_local_data_source.dart';
import 'package:clean_arch_app/features/posts/data/data_sources/post_remote_data_source.dart';
import 'package:clean_arch_app/features/posts/data/repositories/post_repo_impl.dart';
import 'package:clean_arch_app/features/posts/domain/entities/post_entity.dart';
import 'package:clean_arch_app/features/posts/domain/use_cases/get_post.dart';
import 'package:data_connection_checker_tv/data_connection_checker.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';

part 'post_state.dart';

class PostCubit extends Cubit<PostState> {
  PostCubit() : super(PostInitial());

  eitherFailureOrPost(int id) async {
    emit(GetPostLoading());
    final failureOrPost = await GetPost(
      postRepo: PostRepoImpl(
        networkInfo: NetworkInfoImpl(DataConnectionChecker()),
        postRemoteDataSource: PostRemoteDataSource(
          apiConsumer: DioConsumer(dio: Dio()),
        ),
        postLocalDataSource: PostLocalDataSource(cacheHelper: CacheHelper()),
      ),
    ).call(params: PostParams(id: id.toString()));

    failureOrPost.fold(
      (failure) => emit(GetPostFailure(errorMessage: failure.errorMessage)),
      (post) => emit(GetPostSuccess(postEntity: post)),
    );
  }
}
