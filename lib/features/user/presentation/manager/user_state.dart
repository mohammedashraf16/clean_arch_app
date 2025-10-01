part of 'user_cubit.dart';

@immutable
sealed class UserState {}

final class UserInitial extends UserState {}
final class GetUserLoading extends UserState {}
final class GetUserFailure extends UserState {
  final String errorMessage;

  GetUserFailure({required this.errorMessage});
}
final class GetUserSuccess extends UserState {
  final UserEntity userEntity;
  GetUserSuccess({required this.userEntity});
}
