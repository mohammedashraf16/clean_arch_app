import 'package:clean_arch_app/core/connection/network_info.dart';
import 'package:clean_arch_app/core/errors/exceptions.dart';
import 'package:clean_arch_app/core/errors/failure.dart';
import 'package:clean_arch_app/core/params/params.dart';
import 'package:clean_arch_app/features/posts/data/data_sources/post_local_data_source.dart';
import 'package:clean_arch_app/features/posts/data/data_sources/post_remote_data_source.dart';
import 'package:clean_arch_app/features/posts/domain/entities/post_entity.dart';
import 'package:clean_arch_app/features/posts/domain/repositories/post_repo.dart';
import 'package:dartz/dartz.dart';

class PostRepoImpl extends PostRepo {
  final NetworkInfo networkInfo;
  final PostRemoteDataSource postRemoteDataSource;
  final PostLocalDataSource postLocalDataSource;

  PostRepoImpl({
    required this.networkInfo,
    required this.postRemoteDataSource,
    required this.postLocalDataSource,
  });

  @override
  Future<Either<Failure, PostEntity>> getPost({required PostParams params}) async{
    if(await networkInfo.isConnected!){
      try{
        final remotePosts = await postRemoteDataSource.getPost(params: params);
        postLocalDataSource.cachePost(remotePosts);
        return Right(remotePosts);
      }on ServerException catch(e){
        return Left(Failure(errorMessage: e.errorModel.errorMessage));
      }
    }else{
     try{
       final localPost = await postLocalDataSource.getLastPosts();
       return Right(localPost);
     }on CacheException catch(e){
       return Left(Failure(errorMessage: e.errorMessage));
     }
    }
  }
}
