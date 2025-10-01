import 'package:clean_arch_app/core/errors/failure.dart';
import 'package:clean_arch_app/core/params/params.dart';
import 'package:clean_arch_app/features/posts/domain/entities/post_entity.dart';
import 'package:clean_arch_app/features/posts/domain/repositories/post_repo.dart';
import 'package:dartz/dartz.dart';

class GetPost {
  final PostRepo postRepo;

  GetPost({required this.postRepo});

  Future<Either<Failure, PostEntity>> call({required PostParams params}) async {
    return await postRepo.getPost(params: params);
  }
}
