part of 'post_cubit.dart';

@immutable
sealed class PostState {}

final class PostInitial extends PostState {}
final class GetPostLoading extends PostState {}
final class GetPostFailure extends PostState {
  final String errorMessage;
  GetPostFailure({required this.errorMessage});
}
final class GetPostSuccess extends PostState {
  final PostEntity postEntity;
  GetPostSuccess({required this.postEntity});
}
