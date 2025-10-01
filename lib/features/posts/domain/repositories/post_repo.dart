import 'package:clean_arch_app/core/errors/failure.dart';
import 'package:clean_arch_app/core/params/params.dart';
import 'package:clean_arch_app/features/posts/domain/entities/post_entity.dart';
import 'package:dartz/dartz.dart';

abstract class PostRepo{
  Future<Either<Failure,PostEntity>> getPost({required PostParams params});
}